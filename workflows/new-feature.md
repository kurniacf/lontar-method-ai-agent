# Workflow — New Feature (end-to-end)

Owner: `fullstack-feature` (or `backend-engineer` / `frontend-engineer` if scope is single-stack).

## 0. Router dispatch

Router reads intent → dispatches to `fullstack-feature`. Chunks loaded per `rag/INDEX.md`.

## 1. Contract (architect optional)

If the feature is non-trivial or cross-stack:
- Escalate to `architect` → produces ADR at `docs/adr/NNNN-*.md`.
- ADR specifies: entity shape, API path + payload, FE flow, RBAC perm.

If trivial, skip — but write a short contract in the PR description.

## 2. Backend scaffolding

In order:

1. **Entity** — `internal/entity/<name>.go`. Use `templates/backend/entity.go.tpl`. Methods for state transitions live here.
2. **Migration** — `migrations/NNNNNN_*.up.sql` + `.down.sql`. Use `templates/backend/migration_*.sql.tpl`. Include permissions if new RBAC.
3. **Repository** — `internal/repository/<name>_repository.go`. Use `templates/backend/repository.go.tpl`. Methods take `ctx`, return entities.
4. **UseCase** — `internal/usecase/<name>_usecase.go`. Uses repos + gateways. Returns DTOs.
5. **Handler** — `internal/delivery/http/<name>_handler.go`. Uses `templates/backend/handler.go.tpl`. Swagger annotations **required**.
6. **Route** — add to `internal/delivery/http/route/route.go` with correct `RequirePermission(...)`. Use `templates/backend/route.go.tpl`.
7. **IoC wiring** — `internal/infrastructure/container.go`: register repo + usecase + handler.
8. **Seeder (optional)** — `cmd/seed/<name>_seeder.go` if default data needed.

## 3. Backend gates

```bash
cd <backend-folder>
go build ./...
go vet ./...
gofmt -s -l .                      # must be empty
go test ./... -race -count=1
make migrate-up                     # apply the new migration
make seed                          # reseed to verify
make swagger                       # regen OpenAPI docs
```

**Commit checkpoint:** `feat(<scope>): add <Entity> backend`

## 4. Frontend scaffolding

In order:

1. **Types** — `src/core/types/<domain>.ts`. Use `templates/frontend/schema-zod.ts.tpl` for Zod schemas.
2. **Service** — `src/core/services/<domain>-service.ts`. Methods return `Promise<ApiResponse<T>>`.
3. **Hook** — `src/core/hooks/use-<domain>.ts`. Query key `['<domain>', params]`. Invalidate on mutations.
4. **Page / component** — `src/app/<group>/<path>/page.tsx` via `templates/frontend/page.tsx.tpl`. Use `useHook()` to fetch; RHF + Zod for forms.
5. **i18n** — add keys to `src/core/i18n/locales/{id,en}.ts`. See `skills/i18n-copy.md`.
6. **Sidebar entry (if new route)** — `src/core/config/sidebar-menu.ts`.

## 5. Frontend gates

```bash
cd <frontend-folder>
pnpm type-check
pnpm lint
pnpm format:check
pnpm test                          # if tests exist
pnpm dev                           # manual: verify in browser
```

**Commit checkpoint:** `feat(<scope>): add <feature> frontend`

## 6. Integration check

- Open the feature in browser as the appropriate role (`superadmin@example.com`, etc.).
- Exercise happy + at least one error path (e.g. invalid form, missing perm).
- Confirm DataTable + toast + redirect behaviours match `rules/frontend.md`.

## 7. Tests (test-engineer)

Minimum per layer touched:
- BE repo: 1 create + 1 not-found test.
- BE usecase: 1 happy + 1 error-path.
- BE handler: 1 auth-required + 1 perm-denied + 1 happy.
- FE hook: 1 success + 1 error-toast.
- FE page: 1 render + 1 interaction.

**Commit checkpoint:** `test(<scope>): cover <feature>`

## 8. Code review

Hand to `code-reviewer` (Opus). Red-team pass if security-adjacent.

- APPROVE → proceed.
- REQUEST_CHANGES → fix, re-review.

## 9. Knowledge sync

Hand to `knowledge-writer`. Updates:
- `KNOWLEDGE.md` + `KNOWLEDGE-BACKEND.md` + `KNOWLEDGE-FRONTEND.md` (structure counts + entity tables + migrations).
- `rag/chunks/**` matching the change.
- `rag/INDEX.md` (if new chunk) + `rag/glossary.md` (if new term).

**Commit checkpoint:** `docs(scope): document <feature>`

## 10. PR

Use `skills/pr-description.md` template. Include:
- Summary (why).
- Screenshots (for UI).
- Test plan.
- Migration number + down-path.
- Closes / Depends.

## Branches + merge

- Feature branch: `feat/<scope>-<short-desc>`.
- Target: `dev_<branch>` (auto-deploys) OR `main` (manual gate).
- One feature = one PR. Multi-PR features need architect-owned sequencing.

## Typical timing

| Step | Minutes (small feature) | Minutes (medium feature) |
|------|-------------------------|--------------------------|
| Contract | 0-10 | 20-40 |
| BE scaffolding | 20-40 | 60-120 |
| BE gates | 2-5 | 5-10 |
| FE scaffolding | 20-40 | 60-120 |
| FE gates | 2-5 | 5-10 |
| Tests | 20-30 | 40-80 |
| Review | 10 | 20-30 |
| Knowledge | 5-10 | 15-20 |

Total: 1-2 hours for small, half-day for medium.
