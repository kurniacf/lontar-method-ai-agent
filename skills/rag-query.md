# Skill — RAG Query

> Pick the smallest set of chunks that answers the question.

## Procedure

1. **Read `ai-agent/rag/INDEX.md`** — scan the topic table + keyword shortcuts.
2. **Identify 1-3 candidate chunks.** Prefer specific over general (e.g. `backend/certificates.md` over `backend/usecases.md` for cert work).
3. **Read those chunks.** Not the source `KNOWLEDGE-*.md`.
4. **Follow cross-links at chunk bottom** only if a referenced concept is missing.
5. If you needed 4+ chunks, the task is cross-cutting → consider escalating to **architect** or **fullstack-feature**.

## Keyword → chunk cheat-sheet

| User says… | Load |
|---|---|
| entity, table, GORM model | `backend/entities.md` |
| endpoint, API, handler, route | `backend/handlers-routes.md` + `backend/usecases.md` |
| permission, RBAC, role | `overview/roles.md` + `backend/auth-rbac.md` |
| migration, schema change | `backend/migrations.md` + `backend/entities.md` |
| Midtrans, payment, webhook | `backend/midtrans.md` |
| certificate, PDF, QR, verify | `backend/certificates.md` |
| class, batch, instructor | `backend/entities.md` + `backend/handlers-routes.md` |
| syllabus | `backend/handlers-routes.md` (has syllabus routes) |
| upload, file, MinIO | `backend/minio.md` |
| OAuth, OTP, JWT | `backend/auth-rbac.md` |
| page, UI, component | `frontend/route-groups.md` + relevant page-group chunk |
| hook, query, mutation | `frontend/tanstack-hooks.md` |
| axios, interceptor | `frontend/api-client.md` |
| theme, i18n, language | `frontend/theme-sync.md` |
| redux, slice, selector | `frontend/redux-slices.md` |
| env, port, config | `backend/env-vars.md` |

## Anti-patterns

- ❌ Reading `KNOWLEDGE-BACKEND.md` to "get context."
- ❌ Loading 6+ chunks pre-emptively.
- ❌ Re-reading a chunk you already opened in this session.
- ❌ Listing a directory to "see what's there." Use `Grep`.

## Escalation

If no chunk matches and the question is genuinely cross-domain, escalate to the **architect** agent.

If a chunk is clearly stale (contradicts current code), flag to **knowledge-writer** and proceed with code-sourced truth.
