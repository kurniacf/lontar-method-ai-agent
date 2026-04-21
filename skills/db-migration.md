# Skill — Database Migration (golang-migrate + GORM)

## Create a migration pair

```bash
cd <backend-folder>
make migrate-create NAME=add_voucher_fields
```

This creates:
- `migrations/00003X_add_voucher_fields.up.sql`
- `migrations/00003X_add_voucher_fields.down.sql`

## Write the UP

Rules:
- **Idempotent.** Use `CREATE TABLE IF NOT EXISTS`, `ADD COLUMN IF NOT EXISTS`, `CREATE INDEX IF NOT EXISTS`.
- **UUID PKs** — `id UUID PRIMARY KEY DEFAULT uuid_generate_v4()`.
- **Soft delete** — include `is_deleted BOOLEAN NOT NULL DEFAULT FALSE`, `deleted_at TIMESTAMP NULL`.
- **Audit cols** — `created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP`, `updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP`.
- **Foreign keys** — always named constraints: `CONSTRAINT fk_vouchers_user_id FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT`.
- **Indexes** — add on every FK and on any column used for filter/sort (`status`, `is_deleted`, `created_at`).
- **Permissions** — if introducing a module, add rows to `permissions` and sync `role_permissions` here too (so the migration is self-contained).

Template:

```sql
BEGIN;

CREATE TABLE IF NOT EXISTS vouchers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code VARCHAR(32) UNIQUE NOT NULL,
    discount_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    expires_at TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_vouchers_code ON vouchers(code);
CREATE INDEX IF NOT EXISTS idx_vouchers_is_deleted ON vouchers(is_deleted);

INSERT INTO permissions (id, name, display_name, module, description)
VALUES
    (uuid_generate_v4(), 'vouchers.view',   'View Vouchers',   'vouchers', 'Can view vouchers'),
    (uuid_generate_v4(), 'vouchers.manage', 'Manage Vouchers', 'vouchers', 'Can create/edit/delete vouchers')
ON CONFLICT (name) DO NOTHING;

-- Grant to superadmin + admin
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM   roles r JOIN permissions p ON p.name IN ('vouchers.view','vouchers.manage')
WHERE  r.name IN ('superadmin','admin')
ON CONFLICT DO NOTHING;

COMMIT;
```

## Write the DOWN

Reverse UP. `DROP TABLE IF EXISTS …`. Remove perms.

```sql
BEGIN;

DELETE FROM role_permissions WHERE permission_id IN
    (SELECT id FROM permissions WHERE name IN ('vouchers.view','vouchers.manage'));

DELETE FROM permissions WHERE name IN ('vouchers.view','vouchers.manage');

DROP TABLE IF EXISTS vouchers;

COMMIT;
```

## Apply

```bash
make migrate-up           # apply pending
make migrate-status       # show current version
make migrate-down         # rollback one
make migrate-force VERSION=29   # fix dirty state
make migrate-fresh        # DROP SCHEMA CASCADE + re-apply (destructive)
```

## GORM gotchas (see `rules/backend.md`)

- **Zero-value updates silently dropped** when using `Updates(struct{})`. Use `UpdateFields(ctx, id, map[string]interface{})`.
- `DeletedAt *time.Time` + `IsDeleted bool` — **not** GORM's `gorm.DeletedAt`. Queries must `WHERE is_deleted = false`.
- `Preload()` for eager loading associations. Chain with dot paths: `.Preload("Modules.SubModules.Materials")`.
- `BeforeCreate` hooks generate UUIDs. Don't set `ID` manually.

## Post-migration steps

1. Update entity struct to match new columns.
2. Update repo methods if new indexes enable new queries.
3. Update seeder if seeded data needs new column values.
4. `go build ./...` + `go vet ./...`.
5. Run `make seed` on a throw-away DB to verify.
6. Update `rag/chunks/backend/migrations.md` via knowledge-writer.

## Related

- `rag/chunks/backend/migrations.md` — full history
- `skills/rbac-change.md` — permission-specific migration caveats
- `rules/backend.md`
