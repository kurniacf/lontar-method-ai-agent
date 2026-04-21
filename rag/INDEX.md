# RAG Index — "Load the smallest slice that answers the question."

**How to use:** any agent starts by reading THIS FILE. Pick 1-3 chunk paths that match the task, then `Read` only those. Never load full `KNOWLEDGE-*.md` files.

## Topic → Chunk routing

| Topic / keyword | Chunk path | Size (est) | Related |
|---|---|---|---|
| Project purpose, target users, standards | `rag/chunks/overview/purpose.md` | 400 tok | roles, branding |
| Roles (superadmin/admin/instructor/member), hierarchy, permissions catalog | `rag/chunks/overview/roles.md` | 600 tok | auth-rbac |
| Development mode, pre-launch flags, integration status summary | `rag/chunks/overview/status.md` | 900 tok | integration-status |
| Brand, company, contacts, domains | `rag/chunks/overview/branding.md` | 350 tok | — |
| Go / Gin / GORM / Postgres versions, Docker ports | `rag/chunks/backend/tech-stack.md` | 400 tok | env-vars |
| Clean Architecture, IoC container, DI wiring | `rag/chunks/backend/architecture.md` | 1200 tok | entities, repositories, usecases |
| All entities (User, Training, Class, Certificate, Syllabus, …) | `rag/chunks/backend/entities.md` | 2400 tok | migrations, repositories |
| Repository method lists | `rag/chunks/backend/repositories.md` | 1400 tok | entities, usecases |
| Use case method lists | `rag/chunks/backend/usecases.md` | 1600 tok | repositories, handlers-routes |
| HTTP handlers + full route table | `rag/chunks/backend/handlers-routes.md` | 2400 tok | usecases, auth-rbac |
| Auth middleware, JWT, OAuth, OTP, RBAC cache | `rag/chunks/backend/auth-rbac.md` | 1000 tok | overview/roles, redis |
| Database migrations (29 files) | `rag/chunks/backend/migrations.md` | 1100 tok | entities, seeders |
| Seeders, seed users, DPO program, test-flow | `rag/chunks/backend/seeders.md` | 700 tok | migrations |
| MinIO bucket, paths, size limits, fallback | `rag/chunks/backend/minio.md` | 600 tok | env-vars, certificates |
| Redis cache keys (role_perms, otp, rate-limit) | `rag/chunks/backend/redis.md` | 500 tok | auth-rbac, env-vars |
| RabbitMQ publishers + channel nil-safety | `rag/chunks/backend/rabbitmq.md` | 450 tok | env-vars |
| Midtrans Snap gateway, webhook, channels | `rag/chunks/backend/midtrans.md` | 750 tok | usecases, env-vars |
| Certificate subsystem (PDF + QR + verify + revoke) | `rag/chunks/backend/certificates.md` | 900 tok | entities, minio |
| Full env var list (server, DB, JWT, SMTP, OAuth, MinIO, Midtrans, Turnstile) | `rag/chunks/backend/env-vars.md` | 900 tok | — |
| Frontend tech stack (Next 14, Radix, Tiptap, Redux) | `rag/chunks/frontend/tech-stack.md` | 600 tok | app-router, api-client |
| App Router setup, providers, middleware | `rag/chunks/frontend/app-router.md` | 800 tok | auth-flow |
| Route groups summary (public/dashboard/admin/instructor) | `rag/chunks/frontend/route-groups.md` | 700 tok | admin-pages, member-pages, instructor-pages, public-pages |
| Components (layout, auth, editor, quiz, UI, training) | `rag/chunks/frontend/components.md` | 1000 tok | — |
| Redux store, slices, thunks, selectors | `rag/chunks/frontend/redux-slices.md` | 900 tok | api-client, theme-sync |
| React Query hooks inventory (per domain) | `rag/chunks/frontend/tanstack-hooks.md` | 1200 tok | api-client |
| Axios client, interceptors, token storage, services | `rag/chunks/frontend/api-client.md` | 1100 tok | auth-flow, tanstack-hooks |
| Auth flow (login/register/OAuth/OTP/reset, boot, multi-tab) | `rag/chunks/frontend/auth-flow.md` | 750 tok | api-client |
| Theme + language + 4-source preference sync | `rag/chunks/frontend/theme-sync.md` | 500 tok | redux-slices |
| Admin pages (23) | `rag/chunks/frontend/admin-pages.md` | 1100 tok | tanstack-hooks, components |
| Member/dashboard pages (21) + checkout flow | `rag/chunks/frontend/member-pages.md` | 900 tok | tanstack-hooks |
| Instructor pages (5) | `rag/chunks/frontend/instructor-pages.md` | 450 tok | tanstack-hooks |
| Public pages (16) | `rag/chunks/frontend/public-pages.md` | 800 tok | auth-flow |
| Per-page wiring status matrix | `rag/chunks/frontend/integration-status.md` | 800 tok | admin/member/instructor/public-pages |

## Keyword shortcuts

| If the user mentions… | Load |
|---|---|
| entity, migration, GORM, table | backend/entities + backend/migrations |
| endpoint, route, handler, API | backend/handlers-routes + backend/usecases |
| permission, RBAC, role | overview/roles + backend/auth-rbac |
| Midtrans, payment, gateway, snap | backend/midtrans + backend/usecases |
| certificate, PDF, QR, verify | backend/certificates |
| class, batch, instructor, competency | backend/entities + backend/handlers-routes |
| syllabus | backend/handlers-routes + frontend/admin-pages |
| upload, file, MinIO, avatar | backend/minio |
| OAuth, Google, GitHub, OTP | backend/auth-rbac |
| page, component, UI, route | frontend/route-groups + relevant page-group chunk |
| hook, query, mutation, TanStack | frontend/tanstack-hooks |
| interceptor, axios, snake/camel | frontend/api-client |
| theme, dark mode, language, i18n | frontend/theme-sync |
| Redux, authSlice, selector | frontend/redux-slices |
| admin page wiring | frontend/admin-pages |
| checkout, cart, order | frontend/member-pages + backend/midtrans |
| Docker, env, port, PostgreSQL config | backend/env-vars |

## Query examples

See `rag/QUERIES.md` for worked examples.

## Glossary

See `rag/glossary.md` for project-specific terminology.

## Rules

1. **Read this file first.** Every agent must consult INDEX.md before any other reads.
2. **Pick 1-3 chunks.** Never load 4+ chunks unless the router explicitly requests a sweep.
3. **Follow cross-links at the bottom of each chunk** if a referenced concept is missing — but only after reading the primary chunks.
4. **Don't read `KNOWLEDGE-*.md` in full.** Those files are the source for chunking; use them only if a chunk is stale or missing (and then update the chunk).
