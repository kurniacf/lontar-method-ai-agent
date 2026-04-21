---
source: KNOWLEDGE-BACKEND.md
sections: "§ UseCase Layer"
last_synced: YYYY-MM-DD
tokens_estimate: 1600
related: [repositories, handlers-routes]
---

# Use Cases

> **Example chunk.** Replace with your actual usecase method map.

Each usecase coordinates 1..N repositories + gateway services for a bounded context. Pattern:

```go
type DomainUseCase struct {
    repo       *repository.DomainRepository
    otherRepo  *repository.OtherRepository
    cache      *cache.RedisService
    // ...
}
```

## Conventions

- All methods take `context.Context` first.
- Inputs are DTOs from `internal/model/`.
- Outputs are response DTOs (map from entity inside the usecase).
- Validation happens here — not in the handler.
- State transitions call entity methods (`entity.Publish()`, `entity.Revoke()`).

## Expected usecases

At minimum:

- **UserUseCase** — Auth (login/register/refresh/verify/reset), OAuth (provider URL + callback), OTP (send/verify/resend w/ rate limit), Profile (detail, update, change password, avatar upload/delete, preferences, sessions, activities), Admin (CRUD, bulk ops, export, activate/deactivate/ban/unban/restore, change role).
- **RoleUseCase** — CRUD, AssignPermissions, GetAllPermissions (grouped by module), ChangeUserRole, cache-invalidation helper.
- **{{DomainUseCase}}** (one per bounded context) — CRUD, state transitions, domain-specific reads (stats, listings with filters).
- **CartUseCase / OrderUseCase / EnrollmentUseCase** if you have commerce — checkout (with gateway integration), payment proof upload, admin verification, cron-expiry helper.
- **CertificateUseCase / ClassUseCase / SyllabusUseCase** if you have credentialing — generate (single + bulk), revoke, public verify, PDF regen.

## Shared helpers

- `logActivity(ctx, ...)` — async activity log write.
- `checkRateLimit(ctx, key, max, window)` — Redis INCR + EXPIRE.
- `sendEmailAsync(ctx, to, slug, lang, data)` — goroutine dispatch.

## Related

- `backend/handlers-routes.md`
- `backend/midtrans.md` (if payment gateway)
- `backend/certificates.md` (if PDF flow)
