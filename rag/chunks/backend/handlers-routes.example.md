---
source: KNOWLEDGE-BACKEND.md
sections: "§ Handlers + § Route Definitions"
last_synced: YYYY-MM-DD
tokens_estimate: 2400
related: [usecases, auth-rbac]
---

# Handlers & Routes

> **Example chunk.** Replace with your actual route table. Base path conventionally `/api`.

## Handler pattern

```
parse → extract JWT context (user_id, user_code, role_name, role_level)
  → call usecase
  → response.Success(c, code, msg, data) / response.Error(c, code, msg, errStr)
```

## Response envelope (uniform)

```json
{
  "success": true,
  "message": "Berhasil",
  "data": { ... },
  "meta": { "page": 1, "per_page": 10, "total": 100, "total_pages": 10 }
}
```

## Middleware chain

```
CORS → RequestLogger → [RequireAuth] → [RBAC] → Handler → AuditMiddleware (async, POST/PUT/DELETE)
```

## Public (no auth) — typical

| Method | Path | Handler |
|--------|------|---------|
| POST | /auth/login | UserHandler.Login |
| POST | /auth/register | UserHandler.Register |
| POST | /auth/refresh-token | UserHandler.RefreshToken |
| POST | /auth/verify-otp | UserHandler.VerifyOTP |
| POST | /auth/reset-password | UserHandler.ResetPassword |
| POST | /auth/send-reset-password | UserHandler.SendResetPassword |
| POST | /auth/resend-otp | UserHandler.ResendOTP |
| GET  | /auth/oauth2/:provider | OAuthHandler.Initiate |
| POST | /auth/oauth2/url | OAuthHandler.GetLoginURL |
| GET  | /auth/oauth2/:provider/callback | OAuthHandler.Callback |
| GET  | /health | Health |
| GET  | /swagger/*any | Swagger UI |
| POST | /payments/{{gateway}}/notification | OrderHandler.Webhook (if payment gateway) |

## Authenticated — Profile (typical)

GET/PUT `/profile`, PUT `/profile/change-password`, POST `/profile/logout`, GET/PUT `/profile/preferences`, POST/DELETE `/profile/avatar`, GET/DELETE `/profile/sessions(/:sid)`, GET `/profile/activities`, GET `/profile/dashboard`.

## Admin — domain routes

Pattern:

```go
admin := api.Group("/admin").Use(mw.RequireAuth(), mw.RequireMinHierarchy(80))
admin.GET("/{{resource}}s", mw.RequirePermission("{{module}}.view"), handler.List)
admin.POST("/{{resource}}s", mw.RequirePermission("{{module}}.create"), handler.Create)
// ... etc
```

Every admin route must carry a specific `RequirePermission(...)` OR `RequireMinHierarchy(...)` — not just `RequireAuth()`.

## Instructor / teacher routes (if applicable)

Guarded by `RequireMinHierarchy(50)` + per-permission checks for resource scope.

## When populating this chunk

For each route table, fill in the real method + path + handler name for your domain. Keep the tables grouped (public / profile / domain-admin / domain-instructor / etc.) — easier to scan.

## Related

- `backend/auth-rbac.md` — middleware internals
- `backend/usecases.md` — what each handler calls
