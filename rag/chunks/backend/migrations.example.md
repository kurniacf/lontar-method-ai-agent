---
source: KNOWLEDGE-BACKEND.md
sections: "§ Database Migrations"
last_synced: YYYY-MM-DD
tokens_estimate: 1100
related: [entities, seeders]
---

# Database Migrations

> **Example chunk.** Populate with your migration inventory. Tool: `golang-migrate/v4` (or equivalent).

## List

| # | File | Summary |
|---|------|---------|
| 1 | 000001_create_enums | Postgres ENUM types (gender, role, etc.) |
| 2 | 000002_create_users_table | Users table |
| 3 | 000003_create_refresh_tokens_table | Refresh tokens |
| 4 | 000004_convert_pkid_to_uuid | BIGSERIAL → UUID migration |
| 5 | 000005_edit_user_code_col | Constraints tweak |
| 6 | 000006_create_sequence_table | Sequences for code generation |
| 7 | 000007_create_dynamic_roles_system | Roles + Permissions + RolePermissions + 4 system roles |
| 8 | 000008_create_user_management_tables | Activity logs, password histories, sessions, email templates |
| 9 | 000009_add_otp_email_template | OTP email template |
| 10 | 000010_add_user_preferences | `preferences` JSONB on users |
| 11 | 000011_add_soft_delete_columns | `is_deleted`, `deleted_at` |
| 12 | 000012_add_granular_permissions | Fine-grained perms |
| … | … | Add your domain migrations here (content tables, commerce tables, audit extensions, payment gateway fields, etc.) |

## Commands (`Makefile`)

```bash
make migrate-up
make migrate-down
make migrate-status
make migrate-fresh              # DROP SCHEMA CASCADE + re-apply (destructive)
make migrate-force VERSION=N    # recover from dirty state
make migrate-create NAME=add_foo
```

## Rules when adding a migration

1. Always create pair `.up.sql` + `.down.sql`. DOWN is idempotent (`DROP … IF EXISTS`).
2. Use `CREATE TABLE IF NOT EXISTS`, `ADD COLUMN IF NOT EXISTS` for re-runnability.
3. UUID PKs (`DEFAULT gen_random_uuid()` or `uuid_generate_v4()`).
4. Soft-delete convention: `is_deleted BOOLEAN NOT NULL DEFAULT FALSE`, `deleted_at TIMESTAMP NULL`.
5. Every FK + filter/sort column gets an index.
6. If you introduce a permission, INSERT it + role_permissions link in the same migration — keep it self-contained.

## Related

- `backend/entities.md` — entity ↔ table map
- `backend/seeders.md` — post-migrate data
- `skills/db-migration.md` — procedure
