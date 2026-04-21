# Workflow — Schema Change (migration + entity + types)

Owner: `backend-engineer` → `frontend-engineer` if FE forms mirror.

## 1. Planning

- Read `rag/chunks/backend/migrations.md` + `backend/entities.md`.
- Decide: is this additive (safe), destructive (careful), or a rename (multi-step)?

## 2. Migration

Follow `skills/db-migration.md`:

- `make migrate-create NAME=<slug>` → creates up + down pair.
- UP: `CREATE/ALTER TABLE IF NOT EXISTS`, constraints, indexes, permission inserts.
- DOWN: inverse; drop rows/columns/tables.
- Idempotent (re-runnable).

## 3. Entity update

- Add/remove fields in `internal/entity/<name>.go`.
- Preserve `Audit` embedding + soft-delete methods.
- Add methods for any new state transitions.

## 4. Repository

If new columns are filter/sort-worthy, add methods:

```go
FindByStatus(ctx, status) → ([]Entity, error)
```

Use `UpdateFields(ctx, id, map[string]interface{})` for partial updates — **never** `Updates(struct{})`.

## 5. UseCase / handler / route

- Update DTOs in `internal/model/<domain>_model.go`.
- UseCase methods accept new DTO fields, emit new response fields.
- Handler Swagger annotations updated.
- `make swagger` after changes.

## 6. Backend gates

```bash
cd <backend-folder>
make migrate-fresh        # drop + reapply all — proves migration is clean
make seed
go build ./...
go vet ./...
go test ./... -race -count=1
make swagger
```

## 7. Frontend type + form update

- Update `src/core/types/<domain>.ts` (TypeScript types + Zod schema).
- Update hooks if query keys change.
- Update form pages:
  - New required field → Zod schema + Input component + validation message.
  - Removed field → delete UI + schema entry.
- Forms use Indonesian copy per `skills/i18n-copy.md`.

## 8. Frontend gates

```bash
cd <frontend-folder>
pnpm type-check
pnpm lint
pnpm dev   # smoke the affected forms
```

## 9. Knowledge sync

`knowledge-writer`:

- `KNOWLEDGE-BACKEND.md` — §5 entity fields, §11 migration row.
- `KNOWLEDGE.md` — §5 entity table, §7 migration count/list.
- `rag/chunks/backend/entities.md` + `migrations.md`.
- If new perm: `rag/chunks/overview/roles.md`.

## 10. PR

Commit: `feat(db): add <field/table> to <entity>` or `refactor(db): rename ...`.

Body MUST include:
- Migration number + what it does.
- Down-path verified (`make migrate-down` works).
- Data migration strategy (if any data transform).

## Rename procedure (special)

Renames are 3 PRs:

1. **Add** the new field/column **alongside** the old one. Dual-write from usecase.
2. **Backfill** via a one-off script or migration.
3. **Remove** the old field after at least one release in prod.

## Destructive changes

- DROP COLUMN / DROP TABLE → always back up first.
- For any table with > 1k rows, prefer soft-deprecation (`is_deleted` flag) over hard drop until next major release.
- Coordinate with `devops-engineer` on prod rollout order.

## Anti-patterns

- ❌ Skipping the `migrate-fresh` sanity check.
- ❌ Adding a column without an index where it's filter-used.
- ❌ Forgetting `role_permissions` sync when adding a new permission.
- ❌ Renaming in-place without the multi-step dance.
