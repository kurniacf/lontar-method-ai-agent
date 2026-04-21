---
source: KNOWLEDGE-FRONTEND.md
sections: "§ (dashboard) Route Group"
last_synced: YYYY-MM-DD
tokens_estimate: 900
related: [tanstack-hooks, integration-status]
---

# Member (Dashboard) Pages

Layout: `src/app/(dashboard)/layout.tsx` — UnifiedSidebar (member menus) + DashboardHeader.

## Core member pages (typical)

| Path | Hooks |
|------|-------|
| `/dashboard` | `useMemberDashboardStats()`, `useMyEnrollments()` |
| `/dashboard/kelas` | `useMyEnrollments()` — tabs by status |
| `/dashboard/kelas/[id]` | Enrollment detail |
| `/dashboard/modul/[id]` | `useMaterialDetail()` — renders article/video/document/quiz |
| `/dashboard/checkpoint/[id]` | Quiz player (mock if BE not built) |
| `/dashboard/explore` | Public catalog (reuses public hooks) |
| `/dashboard/cart` | `useCart()`, `useRemoveFromCart()`, `useClearCart()` |
| `/dashboard/checkout` | `useCart()`, `usePaymentSettings()`, `useCheckout()`. Dual payment: manual bank + gateway popup |
| `/dashboard/orders` | `useMyOrders()` — tabs by status, expiry countdown |
| `/dashboard/orders/[id]` | `useMyOrderDetail()`, proof upload, cancel |
| `/dashboard/enrollments` | `useMyEnrollments()` |
| `/dashboard/profil` | Profile + password + sessions + avatar |
| `/dashboard/sertifikat(/[id])` | `useMyCertificates()`, `useCertificateDetail()` (if credentialing) |
| `/dashboard/settings` | Preferences combined |

## Template / demo pages (UI-kit)

`/dashboard/{charts,components,forms,tables,feedback,examples}` — demo pages, not production features.

## Checkout flow (gateway path)

1. User picks "Pay online".
2. `useCheckout({ payment_type: 'payment_gateway', payment_provider: '{{gateway}}' })`.
3. BE returns order with `snap_token` (or equivalent) in response.
4. FE calls `await loadGatewaySnap(clientKey, isSandbox)`.
5. `await payWithSnap(snapToken)` opens popup, resolves on success/pending, rejects on close/error.
6. BE webhook (`/api/payments/{{gateway}}/notification`) marks paid + creates enrollments.
7. FE redirects to `/dashboard/orders/[id]`.

## Checkout flow (manual transfer path)

1. User picks bank from `usePaymentSettings()` radios.
2. `useCheckout({ payment_type: 'manual_transfer', ... })`.
3. BE creates order (`status=pending`, 24h expiry).
4. FE redirects to order detail page.
5. User uploads proof via `useUploadPaymentProof()`.
6. Admin verifies via `/admin/orders`.

## Related

- `frontend/tanstack-hooks.md`
- `frontend/admin-pages.md` — admin-side verify flow
