# Worked Query Examples

Trains the router/agents' intuition for chunk selection. Each example = user intent + chosen persona + chunks + workflow + templates.

---

## 1. "Add an endpoint to list all certificates for a class."

- **Persona:** `backend-engineer`
- **Chunks:** `backend/handlers-routes.md`, `backend/certificates.md`, `backend/entities.md`
- **Workflow:** `workflows/new-feature.md` (skip FE steps)
- **Templates:** `templates/backend/handler.go.tpl`, `templates/backend/route.go.tpl`
- **Gates:** `go build ./...`, `go vet ./...`, `make swagger` after routes change.

## 2. "Create an admin page to manage training categories."

- **Persona:** `frontend-engineer`
- **Chunks:** `frontend/admin-pages.md`, `frontend/tanstack-hooks.md`, `frontend/components.md`
- **Workflow:** `workflows/new-page-admin.md`
- **Templates:** `templates/frontend/admin-page.tsx.tpl`, `templates/frontend/hook-query.ts.tpl`
- **Gates:** `pnpm type-check`, `pnpm lint`, DataTable + ConfirmDialog pattern compliance.

## 3. "Add a new permission `reports.generate` and scope it to admin+."

- **Persona:** `backend-engineer` (+ `knowledge-writer` at end)
- **Chunks:** `overview/roles.md`, `backend/auth-rbac.md`, `backend/migrations.md`
- **Skill:** `skills/rbac-change.md`, `skills/db-migration.md`
- **Workflow:** `workflows/schema-change.md`
- **Gates:** Migration up+down + role_permissions seed sync.

## 4. "Wire the `/dashboard/kelas/[id]` page to the enrollment API."

- **Persona:** `fullstack-feature`
- **Chunks:** `frontend/member-pages.md`, `frontend/tanstack-hooks.md`, `backend/handlers-routes.md`
- **Workflow:** `workflows/new-feature.md`
- **Gates:** FE type-check + BE build + 1 happy-path test per layer.

## 5. "Redesign the hero section of the landing page to look premium."

- **Persona:** `uiux-designer` then `frontend-engineer`
- **Chunks:** `frontend/public-pages.md`, `frontend/components.md`, `overview/branding.md`
- **Skill:** `skills/claude-design.md` (invokes canvas-design + frontend-design built-ins)
- **Templates:** `templates/frontend/component.tsx.tpl`
- **Gates:** Lighthouse a11y ≥ 95, visual review.

## 6. "Checkout returns 500 after Midtrans notification — debug."

- **Persona:** `debugger`
- **Chunks:** `backend/midtrans.md`, `backend/usecases.md`, `backend/handlers-routes.md`, `frontend/member-pages.md`
- **Workflow:** `workflows/bug-fix.md`
- **Output:** written root-cause + minimal fix + regression test.

## 7. "Review this PR that adds the audit-log filter UI."

- **Persona:** `code-reviewer`
- **Chunks:** `frontend/admin-pages.md`, `frontend/tanstack-hooks.md`, `rules/frontend.md`, `rules/naming.md`
- **Workflow:** `workflows/review-pr.md`
- **Output:** APPROVE / REQUEST_CHANGES / COMMENT verdict with inline notes.

## 8. "Add a new entity `Voucher` with code, discount, expiry."

- **Persona:** `backend-engineer` then `fullstack-feature`
- **Chunks:** `backend/entities.md`, `backend/migrations.md`, `backend/repositories.md`, `backend/usecases.md`
- **Workflow:** `workflows/new-feature.md`
- **Templates:** `templates/backend/entity.go.tpl`, `repository.go.tpl`, `usecase.go.tpl`, `migration_{up,down}.sql.tpl`
- **Gates:** Migration pair + handler + route + IoC wired + swagger regenerated.

## 9. "Change avatar upload max size from 2MB to 5MB."

- **Persona:** `backend-engineer` (+ `frontend-engineer` if FE-side limit mirrors)
- **Chunks:** `backend/minio.md`, `backend/usecases.md` (`UploadAvatar`), `rules/backend.md`
- **Scope:** single-usecase change. Skip architect. Update FE validation in `dashboard/profil` too.

## 10. "Why is the RBAC check so slow on cold cache?"

- **Persona:** `debugger` then `backend-engineer`
- **Chunks:** `backend/auth-rbac.md`, `backend/redis.md`, `backend/architecture.md`
- **Skill:** `skills/performance-audit.md`
- **Output:** Redis `role_perms:*` cache miss profile + fix.

## 11. "Translate the onboarding flow error messages to Indonesian."

- **Persona:** `frontend-engineer`
- **Chunks:** `frontend/theme-sync.md` (translation key groups), `frontend/auth-flow.md`
- **Skill:** `skills/i18n-copy.md`
- **Scope:** `src/core/i18n/locales/id.ts` + `en.ts`.

## 12. "Generate production deploy checklist."

- **Persona:** `devops-engineer`
- **Chunks:** `backend/env-vars.md`, `backend/migrations.md`, `backend/minio.md`
- **Workflow:** `workflows/release-prep.md`
- **Output:** Pre-deploy checklist + environment sanity.

## 13. "Document how the Midtrans webhook verifies signatures."

- **Persona:** `knowledge-writer`
- **Chunks:** `backend/midtrans.md` (patch), `backend/usecases.md`
- **Workflow:** `workflows/new-feature.md` §knowledge-sync step.

## 14. "Design a distinctive admin sidebar hero section for the Classes feature."

- **Persona:** `uiux-designer`
- **Chunks:** `frontend/components.md`, `overview/branding.md`
- **Skill:** `skills/claude-design.md` → invokes `canvas-design` (SVG mockup) + `frontend-design` (React output).
- **Output:** SVG mockup + design-token JSON + a Tailwind-based React component draft.

## 15. "Refactor `TrainingUseCase.CreateTraining` — it's 200 lines."

- **Persona:** `backend-engineer` + `code-reviewer` (red-team)
- **Chunks:** `backend/usecases.md`, `backend/repositories.md`, `rules/backend.md`
- **Skill:** `skills/refactor-safely.md`, `skills/code-design.md`
- **Gates:** existing tests green + new method-level tests.

---

## Meta-pattern

For any ambiguous prompt:
1. Router reads `rag/INDEX.md` keyword shortcuts.
2. Picks persona by area (BE/FE/fullstack/design/devops/review/debug).
3. Loads 2-3 chunks from the matching cluster.
4. If chunks disagree with each other, stop → ask user.
