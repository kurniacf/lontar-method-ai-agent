---
source: KNOWLEDGE-BACKEND.md
sections: "§ Repository Layer"
last_synced: YYYY-MM-DD
tokens_estimate: 1400
related: [entities, usecases]
---

# Repositories

> **Example chunk.** Replace with your actual per-repository method lists.

## Generic base — `repository.go`

```go
type BaseRepository[T TableNamer] struct { db *gorm.DB }
```

Methods: `Raw`, `FindAll`, `FindByID`, `FindFirst`, `Where`, `WhereExisting`, `Create`, `BulkCreate` (batches of 100), `Update`, `Delete`, `BulkDelete`, `SoftDelete` (sets `is_deleted=true`).

## Auth / Users (always present)

- **UserRepository** — Find by ID/Code/Email, ExistByEmail, FindAllPaginated, UpdateFields (map), UpdateBanned, UpdateLastLogin, CountByRole, CountByStatus.
- **RoleRepository** — Find by ID/Name, AssignPermissions (replace all), GetPermissionsByRoleID (driven by RBAC middleware), CountUsersByRoleID.
- **PermissionRepository** — FindAll, FindByModule, FindByIDs.
- **RefreshTokenRepository** — Save, FindByToken, RevokeByToken, RevokeAllByUserID, DeleteExpired.
- **SessionRepository** — Create, FindByUserID (paginated), UpdateLastActive, Revoke single / all.
- **PasswordHistoryRepository** — Create, FindRecentByUserID, DeleteOldByUserID (keep last N).
- **ActivityLogRepository** — Create, FindByUserID (paginated), + admin-side `FindAllPaginated(filters)`, `GetStats`, `GetDistinctActions`.

## Domain repositories (example slots)

For every entity in `backend/entities.md`, expect a method set roughly like:
- `Create`, `FindByID` (+ relevant `Preload`), `FindAllPaginated(filters)`, `FindBy<ForeignKey>`.
- `UpdateFields(ctx, id, map[string]interface{})` — zero-value-safe.
- `SoftDelete(ctx, id) error`.
- Counters: `CountBy<Dimension>`, stat helpers.

Document your actual method list when you chunk.

## Patterns

- Always pass `context.Context` as first arg.
- Prefer `UpdateFields(ctx, id, map)` over `Updates(struct{})` — see `rules/backend.md`.
- Soft-delete filter: `.Where("is_deleted = ?", false)` on every query.
- Wrap repo errors via `fmt.Errorf("%s: %w", op, err)` across package boundaries.

## Related

- `backend/entities.md`
- `backend/usecases.md`
