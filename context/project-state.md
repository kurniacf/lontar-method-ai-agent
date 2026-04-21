# Project State (Legacy BDI toolkit — reference only)

> Last updated: 2026-04-13 (Docker/CI pass) | Mode: Pre-launch

## Tooling Status

| Tool | Status | Notes |
|------|--------|-------|
| FE Makefile | ✅ Updated | `<frontend-folder>/Makefile` — Docker-based dev (make dev), 25+ commands |
| FE Dockerfile.dev | ✅ Created | node:20-alpine, pnpm, hot reload via volume mount |
| FE docker-compose.yml | ✅ Created | Port 5055:5051, WATCHPACK_POLLING, env vars for API/storage |
| BE Makefile | ✅ Fixed | Windows-compatible (SHELL:=bash), 30+ commands, port 3010 |
| FE Husky hooks | ✅ Ready | pre-commit (lint-staged), commit-msg (commitlint), pre-push (block main) |
| BE Pre-commit | ✅ Ready | `make pre-commit` — go vet + gofmt check + go build |
| FE Commitlint | ✅ Ready | Conventional commits enforced, 11 types, 13 scopes |
| GitHub Actions FE CI | ✅ Ready | `.github/workflows/frontend-ci.yml` — lint, build, security |
| GitHub Actions BE CI | ✅ Ready | `.github/workflows/backend-ci.yml` — lint, test, build, docker |
| GitLab CI (FE + BE) | ✅ Updated | Prod deploy now manual trigger for safety |
| next.config.js | ✅ Optimized | Security headers, AVIF/WebP, 11 optimizePackageImports |
| FE Dockerfile | ✅ Updated | node:20-alpine, 3-stage, port 5051, HEALTHCHECK, build args |
| FE .dockerignore | ✅ Created | Excludes node_modules, .next, .git, .env, IDE files |
| BE Dockerfile | ✅ Updated | golang:1.24, CGO_ENABLED=0, -ldflags="-s -w", HEALTHCHECK |
| BE entrypoint.sh | ✅ Updated | Wait-for-PostgreSQL retry loop (max 30 attempts) |
| docker-compose.yml | ✅ Fixed | PostgreSQL(5440)+MinIO(9020/9021) only. Redis/RabbitMQ commented out. Bucket auto-create. |
| docker-compose.prod.yml | ✅ Created | Production reference with resource limits, log rotation |
| BE Request Logger | ✅ Added | Request ID + method/path/status/duration/IP logging middleware |
| BE Graceful Shutdown | ✅ Fixed | Now closes Redis connection on shutdown (was missing) |
| BE Cache Invalidation | ✅ Fixed | Role permission cache pattern corrected (`role_perms:*`) |
| BE Storage (MinIO) | ✅ Updated | Relative paths in DB, ResolveStorageURL in responses, STORAGE_PROVIDER env |
| FE Storage Helper | ✅ Added | `getStorageUrl()` in `src/core/utils/storage.ts`, NEXT_PUBLIC_STORAGE_URL |
| Logo/Branding | ✅ Updated | Logo: `logo-{{ORG_SLUG}}-no-bg.png`, Company: `{{ORGANIZATION_NAME}}` |
| BE migrate fresh | ✅ Fixed | Now uses DROP SCHEMA CASCADE (was broken with force 0) |
| RabbitMQ nil-safe | ✅ Fixed | Publisher.Publish() returns error instead of panic when ch=nil |
| FE checkout path | ✅ Fixed | Was POST /orders, now POST /orders/checkout (matches BE) |
| FE dashboard stats path | ✅ Fixed | Was /enrollments/dashboard, now /profile/dashboard (matches BE) |
| Roles page mock | ✅ Removed | Was using hardcoded mockRoles fallback, now API-only |
| Remember Me | ✅ Added | BE: 30-day refresh token. FE: checkbox + localStorage email |
| Theme sync | ✅ Fixed | ThemeSwitcher now syncs to Redux + API (debounced 500ms) |
| Marketplace status | ✅ Verified | All 12 marketplace pages use real API (no mock data) |

## Quick Status

| Domain | Backend | Frontend | Integration |
|--------|---------|----------|-------------|
| Auth (login/register/OAuth/OTP) | Done | Done | ✅ Full |
| User Management (CRUD/bulk/export) | Done | Done | ✅ Full |
| Role & Permission Management | Done | Done | ✅ Full |
| Profile & Preferences | Done | Done | ✅ Full |
| Training Admin (CRUD/publish) | Done | Done | ✅ Full |
| Category Management | Done | Done | ✅ Full |
| Material Editor (rich text/video/doc) | Done | Done | ✅ Full |
| Material Submissions (instructor→admin) | Done | Done | ✅ Full |
| Public Training Catalog | Done | Done | ✅ Full |
| Cart / Checkout / Orders | Done | Done | ✅ Full |
| Enrollments (member + admin) | Done | Done | ✅ Full |
| Payment Settings (admin) | Done | Done | ✅ Full |
| Admin Dashboard Stats | Done | Done | ✅ Full |
| Instructor Dashboard Stats | Done | Done | ✅ Full |
| Member Dashboard | Done | Done | ✅ Full |
| Member Class Detail (kelas/[id]) | Done (via enrollments) | Placeholder | 🚧 FE stub |
| Member Module Viewer (modul/[id]) | Done | Done | ✅ Full |
| Quiz/Checkpoint | Not built | Mock data | 🚧 FE mock only |
| Certificates | Done (entity+repo+usecase+handler+PDF gen+QR) | Needs FE pages | 🚧 BE complete, FE pending |
| Payment Gateway (Midtrans) | Config exists | Not built | ❌ Not built |
| Instructor Classes | Not built | Placeholder | ❌ Not built |
| Instructor Materials Submit | Done | Placeholder | 🚧 BE ready |
| Admin Settings Page | — | Placeholder | 🚧 Coming soon |
| About/Contact Pages | — | Mock data | 🚧 Static |

## Seed Users (Dev)

| Role | Email | Password |
|------|-------|----------|
| superadmin | superadmin@example.com | SuperAdmin@2024 |
| admin | admin@example.com | Admin@2024 |
| instructor | instructor@example.com | Instructor@2024 |
| member | member@example.com | Member@2024 |

## Dev Servers

| Service | Command | Host Port |
|---------|---------|-----------|
| Frontend (Docker) | `cd <frontend-folder> && make dev` | 5055 |
| Frontend (local) | `cd <frontend-folder> && make dev-local` | 5055 |
| Backend | `cd <backend-folder> && make dev` | 3010 |
| PostgreSQL | `cd <backend-folder> && make up` | 5440 |
| MinIO API | (started with make up) | 9020 |
| MinIO Console | (started with make up) | 9021 |
| Swagger UI | — | localhost:3010/swagger/index.html |

## Next Priorities

1. Wire `/dashboard/kelas/[id]` to enrollment detail API
2. Build quiz/checkpoint backend (submission, scoring, passing grade)
3. Build certificate generation (PDF after course completion)
4. Wire instructor materials submission page
5. Integrate payment gateway (Midtrans/Xendit)
