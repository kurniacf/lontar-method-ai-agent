---
source: KNOWLEDGE-BACKEND.md
sections: "§1 Tech Stack"
last_synced: YYYY-MM-DD
tokens_estimate: 400
related: [architecture, env-vars]
---

# Backend Tech Stack

> **Example chunk.** Fill in your actual versions from `go.mod` / `package.json` / equivalent.

Module: `{{YOUR_MODULE_NAME}}` | Base: `{{BACKEND_DIR}}/`

| Component | Version / note |
|-----------|----------------|
| Language runtime | `{{Go 1.24.3 / Node 20 / Python 3.12 / …}}` |
| Web framework | `{{Gin 1.10 / Nest 10 / Django 5 / …}}` |
| ORM / DB driver | `{{GORM 1.30 + gorm.io/driver/postgres 1.6 / Prisma / SQLAlchemy / …}}` |
| Database | `{{PostgreSQL 16 / MySQL 8 / …}}` |
| Cache | `{{Redis 7 via go-redis / ioredis / redis-py}}` |
| Message broker | `{{RabbitMQ 3 / NATS / Kafka / none}}` |
| Object storage | `{{MinIO 7 / S3 / GCS / local}}` |
| Auth | `{{JWT + bcrypt / Auth0 / Supabase / …}}` |
| Payment gateway | `{{Midtrans / Stripe / Xendit / none}}` |
| CAPTCHA | `{{Cloudflare Turnstile / reCAPTCHA / none}}` |
| Email | `{{gomail + SMTP / SendGrid / Postmark / …}}` |
| API documentation | `{{swaggo / OpenAPI spec / Scalar}}` |
| UUID | `{{google/uuid / stdlib-crypto}}` |

## Build output

- Binary / bundle: `{{bin/server / dist/main.js / wheel}}`.
- Docker: multi-stage, non-root runtime, HEALTHCHECK on `/api/health`.
- Port: internal `{{3000}}`, host `{{3010}}` via docker-compose.

## Related

- `backend/architecture.md` — Clean Architecture layering
- `backend/env-vars.md` — env inventory
