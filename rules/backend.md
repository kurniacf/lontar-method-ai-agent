# Rules — Backend (non-negotiable)

These are hard constraints. Breaking them is a blocking issue in `code-reviewer`.

## GORM / database

1. **Use `map[string]interface{}` for partial updates** via `UpdateFields(ctx, id, map)`. `Updates(struct{})` silently skips zero-values (false / "" / 0), which is almost always a bug.
2. **Custom soft-delete** — `is_deleted bool` + `deleted_at *time.Time`. Not GORM's built-in `gorm.DeletedAt`. Queries MUST add `.Where("is_deleted = ?", false)`.
3. **UUID primary keys** — `uuid.UUID` + `gorm:"type:uuid;primaryKey;default:gen_random_uuid()"`. No auto-increment.
4. **Preload associations explicitly** — `.Preload("Modules.SubModules.Materials")`. Never rely on lazy loading.
5. **No raw SQL with user input.** Use parameterised `Where("name = ?", name)`. Never `fmt.Sprintf` into queries.
6. **Code generation pattern** — entity codes use `{PREFIX}{DDMMYY|MMYY}{SEQ}`. Always via the `sequences` table + a `SELECT ... FOR UPDATE` transaction. Never generate codes in usecase — keep in repo.

## Clean Architecture

7. **Handler → usecase → repository → entity.** Never jump layers.
8. **Entities hold behaviour** — `IsBanned()`, `RecordLogin()`, etc. Not just data structs.
9. **Usecase maps DTO ↔ entity.** Repositories return entities, handlers return DTOs via `response.Success()`.
10. **No globals.** IoC container in `main.go` wires everything.

## HTTP / API

11. **Every admin route must have `RequirePermission(...)` or `RequireMinHierarchy(...)`**, not just `RequireAuth()`.
12. **Response envelope** — always `response.Success()` / `response.Error()`. Never `c.JSON()` directly.
13. **Add Swagger annotations** on every new handler. Run `make swagger` after changes.
14. **Return domain errors via `errors.Is`** switching in the handler — pick the right 4xx. Don't default to 500.
15. **Messages user-facing** — Indonesian for member-facing endpoints, English is fine for admin-only.
16. **snake_case in JSON tags.** Frontend Axios converts.
17. **Webhook endpoints verify signatures** before trusting any payload.
18. **Rate-limit sensitive endpoints** (login, OTP, reset-password) via Redis.

## Security

19. **Never log tokens, passwords, or PII.** Use the ActivityLog with hashed / truncated values.
20. **File uploads validate** extension + MIME + size + magic-bytes (avatars). Store path as relative.
21. **RBAC cache invalidation** — any change to `role_permissions` triggers `DeletePattern("role_perms:*")`.
22. **Bcrypt cost ≥ 12** for password hashing. Never MD5/SHA1 a password.
23. **JWT secrets in env** — never committed. `make generate-secrets` for dev defaults.

## Error handling

24. **Error constants live in `pkg/errors/errors.go`.** No inline `errors.New("...")` in usecases.
25. **Wrap with `%w`** across boundaries — preserves `errors.Is` / `errors.As`.
26. **Log once** — middleware logs the request; don't duplicate in handler + usecase.
27. **4xx errors aren't "errors" worth yelling about** — log at debug/info only. 5xx at error.

## Gateways

28. **MinIO paths are relative in DB.** Resolve via `media.ResolveStorageURL()` in responses.
29. **Cloudinary / local fallback** preserved in `MinioService`. Don't remove.
30. **RabbitMQ publishers are nil-safe** — channel may be nil in local dev. Don't panic.

## Testing

31. **Repos tested against real Postgres** (dockertest / local DB). Don't mock GORM.
32. **Usecases tested with mock repos + gateways.**
33. **Handlers tested with `httptest` + real router.**
34. **≥ 1 happy + 1 error-path** per layer, per feature.

## Migrations

35. **Idempotent** — `CREATE TABLE IF NOT EXISTS`, `ADD COLUMN IF NOT EXISTS`.
36. **Always a matching DOWN.** Test with `make migrate-down`.
37. **Permissions land in the migration that introduces them** — keep the migration self-contained.
38. **Index every FK + every filter/sort column.**

## Tooling

39. **Before returning "done"** — `go build ./... && go vet ./... && gofmt -s -l . && go test ./... && make swagger`.
40. **Never `--no-verify`.** If pre-commit fails, fix the cause.
41. **Never commit `.env` / `.secrets.env`.**

## Naming

42. **PascalCase** for exports, **camelCase** for locals, **snake_case** for JSON tags + DB columns + route paths.
43. **Files** lowercase_snake: `certificate_usecase.go`, `class_handler.go`.
44. **Packages** short lowercase: `usecase`, `repository`, `media`, `payment`.

## What NOT to touch without a KurniaCF sign-off

- Pricing placeholder logic (a pre-launch placeholder).
- Core foundational migrations (check with the project owner before renaming or dropping).
- JWT signing algorithm / token shape.
- Permission naming (rename = multi-step migration).
