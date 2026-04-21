# Tech Stack Reference — Compressed

## Frontend (<frontend-folder>/)

| Layer | Tech | Key Info |
|-------|------|----------|
| Framework | Next.js 14.2, App Router | Port 5051, `standalone` output |
| Language | TypeScript 5.0 | `@/*` → `./src/*` alias |
| State | Redux Toolkit 2.0 | Slices: `auth`, `settings` |
| Server State | React Query 5.20 | staleTime 60s, hooks in `core/hooks/` |
| HTTP | Axios 1.6.7 | Auto snake↔camel, token refresh queue |
| UI | Radix UI (shadcn) 37 components | `shared/components/ui/` |
| Styling | Tailwind 3.4, CVA, tailwind-merge | Dark mode: class-based |
| Forms | react-hook-form 7.53 + Zod 3.23 | zodResolver pattern |
| Editor | Tiptap 3.20 (17+ extensions) | slash commands, image resize |
| Charts | Recharts 2.12 | Dashboard stats |
| i18n | Custom (en/id) | `useTranslations()` hook |
| Theme | next-themes 0.4.6 | light/dark/system |

**Route Groups**: `(public)`, `(dashboard)` member, `(admin)`, `(instructor)`

**Services** (in `core/services/`):
- `auth-service.ts` — 13 methods (login, register, OAuth, OTP, profile)
- `user-service.ts` — 39 methods (CRUD, roles, permissions, sessions)
- `training-service.ts` — 49 methods (programs, modules, materials, submissions)
- `marketplace-service.ts` — 29 methods (cart, orders, enrollments, payments)

**Hooks** (in `core/hooks/`):
- `use-users.ts` — 30+ React Query hooks
- `use-trainings.ts` — 40+ React Query hooks
- `use-marketplace.ts` — 25+ React Query hooks
- `use-quiz-state.ts`, `use-quiz-timer.ts` — Quiz logic

## Backend (<backend-folder>/)

| Layer | Tech | Key Info |
|-------|------|----------|
| Framework | Go 1.24.3, Gin 1.10.1 | Port 3000 |
| ORM | GORM 1.30 | PostgreSQL 16 |
| Cache | Redis 7 (go-redis/v9) | Permission cache 5min TTL |
| Messaging | RabbitMQ 3 (amqp091-go) | Async email via main_event_bus |
| Storage | MinIO (minio-go/v7) | Bucket: training-assets |
| Auth | JWT v4.5.2, bcrypt, OAuth2 | Access 15m, Refresh 7d |
| Email | gomail + template renderer | SMTP via Gmail |
| Docs | Swaggo | Auto-gen Swagger |

**Architecture**: Clean Architecture
```
entity → repository (14) → usecase (7) → handler (8) → routes
```

**Middleware**: `RequireAuth()`, `RequireRole()`, `RequireMinHierarchy()`, `RequirePermission()`

**DI Container**: `internal/infrastructure/container.go`

**Key Patterns**:
- UUID primary keys everywhere
- Soft delete: `is_deleted` + `deleted_at` (not GORM default)
- Code gen: `US[DDMMYY]XX#####` via `sequences` table
- GORM zero-value: use `map[string]interface{}` for partial updates
- 17 migrations in `migrations/`
- Modular seeder in `cmd/seed/`

## Docker Services (docker-compose.yml)

| Service | Image | Ports |
|---------|-------|-------|
| PostgreSQL | postgres:16-alpine | 5432 |
| Redis | redis:7-alpine | 6379 |
| RabbitMQ | rabbitmq:3-management | 5672, 15672 |
| MinIO | minio/minio:latest | 9000, 9001 |
