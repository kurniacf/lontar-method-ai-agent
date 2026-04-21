---
source: KNOWLEDGE-BACKEND.md
sections: "§ Clean Architecture + IoC Container"
last_synced: YYYY-MM-DD
tokens_estimate: 1200
related: [entities, repositories, usecases, handlers-routes]
---

# Clean Architecture & IoC

> **Example chunk.** Fill with your layering, middleware chain, and IoC container counts.

## Layer diagram

```
HTTP Request
  └─ Middleware (CORS → RequestLogger → Auth → RBAC → Handler → AuditLog async)
      └─ Delivery / HTTP (parse, call usecase, format response)
          └─ UseCase (business rules, orchestration)
              ├─ Repository (ORM / SQL access)
              └─ Gateway (cache, storage, messaging, crypto, payment, ...)
                  └─ Entity (domain models, table mappings)
                      └─ Persistence (Postgres / Redis / RabbitMQ / MinIO)
```

## IoC container (`internal/infrastructure/container.go`)

| Layer | Count | Notes |
|-------|-------|-------|
| Repositories | {{N}} + a generic base | One per entity |
| Gateway services | {{M}} | JWT, hashing, OAuth, encryption, storage (primary + fallback), cache, OTP, CAPTCHA, payment, PDF, audit, email |
| Message publishers | {{P}} | Domain events |
| Use cases | {{K}} | One per bounded context |
| Handlers | {{H}} | One per resource family |

### Exposed fields on `Container` (example)

```go
type Container struct {
    {{UserHandler, OauthHandler, RoleHandler, ...}}
    JWTService   *security.JWTService       // for auth middleware
    RoleRepo     *repository.RoleRepository // for RBAC middleware
    RedisService *cache.RedisService        // for RBAC cache
    OrderUseCase *usecase.OrderUseCase      // for cron scheduler
    AuditLogger  *audit.AuditLogger         // for audit middleware
}
```

## Clean-architecture rules (project convention)

1. No cross-layer imports except downward.
2. Entities hold domain behaviour, not just data.
3. Repositories return domain entities.
4. Usecases map entity ↔ DTO and contain validation.
5. Handlers know HTTP only.
6. Gateways live behind interfaces so tests can swap them.

## Related

- `backend/entities.md`, `backend/repositories.md`, `backend/usecases.md`, `backend/handlers-routes.md`
