---
source: KNOWLEDGE-BACKEND.md
sections: "§ Middleware + Auth details"
last_synced: YYYY-MM-DD
tokens_estimate: 1000
related: [handlers-routes, redis, overview/roles]
---

# Auth & RBAC

> **Example chunk.** Populate with your actual JWT / RBAC / middleware details.

## JWT tokens

| Token | Storage (FE) | Expiry | Purpose |
|-------|--------------|--------|---------|
| Access | localStorage + cookie (`access_token`) + Redux | 15 min | `Authorization: Bearer <token>` |
| Refresh | localStorage + cookie flag (`has_refresh_token`) | 7d (30d remember-me) | Silent renewal |

- Issuer: `{{example.com}}`.
- Claims: `user_id`, `user_code`, `email`, `role_name`, `role_level`, `role_id`, `exp`, `iat`.
- Refresh rotation: new pair on refresh; old refresh `is_revoked`.

## Auth middleware (`auth_middleware.go`)

- Validates `Authorization: Bearer`.
- Calls `JWTService.ValidateAccessToken()`.
- Sets Gin context keys: `user_id`, `user_code`, `role_name`, `role_level`, `role_id`.
- Returns 401 on missing/invalid/expired.

## RBAC middleware

Three independent functions:

```go
RequireRole("superadmin")        // exact role name
RequireMinHierarchy(50)          // level ≥ threshold
RequirePermission("users.edit")  // explicit perm (Redis-cached, 5-min TTL)
```

`RequirePermission` flow: check Redis `role_perms:{roleID}` → cache miss → repo query → cache (5 min) → compare. Invalidated by `RoleUseCase.AssignPermissions()` via `DeletePattern("role_perms:*")`.

## CORS middleware

- Origins: `CORS_ALLOWED_ORIGINS` env (CSV), fallback `FRONTEND_URL`.
- Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS.
- Credentials: true. Max-Age: 12 h.

## Logging middleware

Attaches `X-Request-ID` (UUID if missing); logs method / path / status / duration / IP / UA.

## Audit middleware

- Runs globally; records only POST / PUT / DELETE.
- Maps route patterns → domain actions via `detectAction(method, path)`.
- Async via `AuditLogger.LogFromGin()` goroutine.

## OAuth

Providers: `{{Google, GitHub, ...}}`. Pattern:
1. FE `POST /auth/oauth2/url` → returns provider URL.
2. FE redirects.
3. Provider callback → backend creates/links user, assigns default role, issues JWT pair, redirects to `FRONTEND_URL/auth/callback?access_token=...&refresh_token=...`.

## OTP

Purposes: `email_verify`, `reset_password`. Storage in Redis (`otp:{purpose}:{identifier}`, 5 min TTL). Cooldown (60 s). Max attempts (5 / 30 min).

## Related

- `backend/redis.md` — cache keys
- `overview/roles.md` — role + permission catalog
