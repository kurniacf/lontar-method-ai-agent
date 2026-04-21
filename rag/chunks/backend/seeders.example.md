---
source: KNOWLEDGE-BACKEND.md
sections: "§ Seeders"
last_synced: YYYY-MM-DD
tokens_estimate: 700
related: [migrations, entities]
---

# Seeders

> **Example chunk.** Populate with your seed plan.

Entry: `cmd/seed/main.go` (or equivalent). Runs as part of `make dev` startup or standalone via `make seed`.

## Order (suggested)

1. Load env (`.secrets.env` then `.env`).
2. Connect to Postgres.
3. Load system roles from DB (superadmin / admin / instructor / member).
4. Create seed users (idempotent — check on email).
5. Seed password history per user.
6. Seed activity log rows (simulated logins).
7. Seed domain entities (your flagship content / sample records).
8. Seed a "happy-path" test user flow (full journey end-to-end for manual QA).
9. Seed any supplementary data (classes, payment settings, feature flags).

## Seed users

| Role | Email | Password | Hierarchy |
|------|-------|----------|-----------|
| superadmin | superadmin@example.com | `SuperAdmin@2024` | 100 |
| admin | admin@example.com | `Admin@2024` | 80 |
| instructor | instructor@example.com | `Instructor@2024` | 50 |
| member | member@example.com | `Member@2024` | 10 |
| member (test flow) | kurnia@example.com | `{{test-password}}` | 10 |

User code format example: `US{DDMMYY}{role-suffix}{seq}`.

## Flagship domain seed

Describe the main seeded content (the the target project showcase seeds a full DPO training program with 8 modules and ~3000-word articles per material). For your project:

- Name: `{{flagship content name}}`
- Slug: `{{flagship-slug}}`
- Category: `{{category-slug}}`
- Records created: `{{summary}}`

## Framework helpers

```go
seedTrainingProgram(db, def)       // idempotent program + module + material
updateModuleContent(db, slug, sort, materials)
```

Types: `seedProgramDef`, `seedModuleDef`, `seedMaterialDef` (or your equivalent).

## Test-flow seeder

A dedicated file (`test_flow_seeder.go`) creates an end-to-end happy path — user → cart → order → enrollment → progress → certificate → activity logs — idempotent on email existence.

## Related

- `backend/migrations.md` — prerequisites for seeding
- `backend/entities.md` — shape of seeded rows
