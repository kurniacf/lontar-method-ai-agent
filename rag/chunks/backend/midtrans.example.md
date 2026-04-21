---
source: KNOWLEDGE-BACKEND.md
sections: "§ Payment gateway integration"
last_synced: YYYY-MM-DD
tokens_estimate: 750
related: [usecases, handlers-routes, env-vars]
---

# Payment Gateway Integration

> **Example chunk.** This template assumes a Midtrans-style popup/snap gateway, but the shape applies to Stripe, Xendit, DOKU, etc. Substitute whatever's appropriate for your region/product.

Location: `internal/gateway/payment/`.

Files:
- `payment_gateway.go` — `PaymentGateway` interface + request/response types.
- `{{provider}}.go` — concrete implementation.

## Interface

```go
type PaymentGateway interface {
    CreateTransaction(ctx, req)   // returns TransactionResponse{SnapToken, RedirectURL, ...}
    CheckStatus(ctx, orderID)     // poll current status
    HandleCallback(ctx, payload)  // verify + parse webhook
    Name() string
    IsEnabled() bool
}
```

## Config

| Env | Purpose |
|-----|---------|
| `{{GATEWAY}}_SERVER_KEY` | Server-side secret (create tx + verify webhook signature) |
| `{{GATEWAY}}_CLIENT_KEY` | Exposed to FE as `NEXT_PUBLIC_{{GATEWAY}}_CLIENT_KEY` |
| `{{GATEWAY}}_IS_PRODUCTION` | `false` = sandbox, `true` = production |

Nil-safe: when keys missing, return an "unconfigured" error instead of panicking.

## Checkout flow

1. Member picks "Pay online" on `/dashboard/checkout`.
2. FE calls `POST /orders/checkout` with `payment_type: "payment_gateway"`.
3. `OrderUseCase.Checkout`:
   - Create `Order` (status=pending).
   - Call `gateway.CreateTransaction(req)` with order code + total + customer.
   - Persist returned `snap_token` (or equivalent) and `expiry_time`.
4. Response returns `snap_token` to FE.
5. FE loads the gateway SDK + opens the payment popup.
6. Gateway sends webhook to **`POST /api/payments/{{gateway}}/notification`** (public, no auth — signature verified).
7. `OrderUseCase.Handle{{Gateway}}Notification(payload)`:
   - Verify signature using server key.
   - On `settlement` / `capture`: mark order paid, create enrollments idempotently.
   - On `cancel` / `deny` / `expire` / `failure`: cancel order.

## Webhook signature

Each provider has its own scheme. Midtrans uses SHA-512 of `order_id + status_code + gross_amount + server_key`. Stripe uses HMAC-SHA256. Document your algorithm here.

## Channels (provider-specific)

`PaymentSetting.GatewayChannels` JSONB whitelists enabled channels. For Midtrans:

```json
["credit_card", "qris", "bca_va", "bni_va", "mandiri_va", "gopay", "shopeepay"]
```

Only whitelisted channels appear in the popup.

## Admin UI

`/admin/payment-settings` typically has two tabs:
- **Manual transfer** — bank entries with proof-upload verification.
- **Payment gateway** — provider entry with `GatewayMode` (sandbox/production) + `GatewayChannels` picker.

## Related

- `backend/usecases.md` — `OrderUseCase.Checkout` + webhook handler
- `backend/env-vars.md`
