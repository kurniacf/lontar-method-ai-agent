# Skill — RBAC Change

Add, rename, or remove a permission without breaking RBAC.

## Before you touch anything

1. Read `rag/chunks/overview/roles.md` to see current perms.
2. Read `rag/chunks/backend/auth-rbac.md` to understand cache + middleware.
3. Confirm the change — adding a perm is cheap, renaming is expensive (FE + BE + migration + cache invalidation).

## Adding a permission

### Migration

Put it in a single migration per `skills/db-migration.md`:

```sql
INSERT INTO permissions (id, name, display_name, module, description)
VALUES (uuid_generate_v4(), 'reports.generate', 'Generate Reports', 'reports', 'Can generate new reports')
ON CONFLICT (name) DO NOTHING;

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r JOIN permissions p ON p.name = 'reports.generate'
WHERE r.name IN ('superadmin','admin')
ON CONFLICT DO NOTHING;
```

### Backend wiring

In `route.go`:

```go
admin.POST("/reports/generate",
    mw.RequirePermission("reports.generate"),
    reportHandler.Generate)
```

### Cache invalidation

If you're adding perms to **existing** roles on a running system, manually invalidate:

```bash
# Redis
redis-cli DEL "role_perms:*"
# OR via the app
roleUseCase.invalidateRoleCache(ctx)
```

The seeder migration handles cold starts.

### Frontend gating (if applicable)

```ts
const canGenerate = useAppSelector(selectHasPermission('reports.generate'));
if (canGenerate) { /* render button */ }
```

### Update sidebar menu

`src/core/config/sidebar-menu.ts` — if the new perm unlocks a page, add a menu entry with the permission check.

### Update overview chunk

After migration merges, update `rag/chunks/overview/roles.md` permission count + module list.

## Renaming a permission

**Never rename in-place.** Procedure:

1. Migration: `INSERT INTO permissions` with the new name.
2. Migration: `INSERT INTO role_permissions` mirroring rows for both names.
3. Update all `RequirePermission("old")` → `RequirePermission("new")`.
4. Update FE selectors.
5. Wait at least one release.
6. New migration: delete `role_permissions` + `permissions` rows for old name.

## Removing a permission

1. Remove all `RequirePermission("x")` call sites (BE + FE).
2. Migration: `DELETE FROM role_permissions WHERE permission_id IN (SELECT id FROM permissions WHERE name = 'x')`; `DELETE FROM permissions WHERE name = 'x'`.
3. Invalidate Redis cache.
4. Update `rag/chunks/overview/roles.md`.

## Sanity checks

- `GET /api/permissions` returns expected list.
- `GET /api/roles/:id` shows perm assigned to role.
- As a user with that role, protected endpoint returns **200**; as a lower role, **403**.
- Clear Redis + retest to verify cache-miss path.

## Common mistakes

- Forgetting `role_permissions` seed — permission exists but is unassigned → **everyone is 403**.
- Forgetting cache invalidation — stale `role_perms:{id}` → **403 even for newly-granted roles**.
- Renaming in-place — breaks running instances mid-deploy. Always add + remove in separate releases.
- Forgetting FE gating — admin sees a button that 403s on click.

## Related

- `skills/db-migration.md`
- `rag/chunks/backend/auth-rbac.md`
- `rag/chunks/backend/redis.md`
