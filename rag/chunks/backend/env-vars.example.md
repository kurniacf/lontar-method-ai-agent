---
source: KNOWLEDGE-BACKEND.md
sections: "§ Config & Environment Variables"
last_synced: YYYY-MM-DD
tokens_estimate: 900
related: [minio, redis, rabbitmq, midtrans]
---

# Backend Environment Variables

> **Example chunk.** Populate with your `.env.example`. Loaded via `joho/godotenv` + mapped to structs in `pkg/config/config.go`.

## Server

```
SERVER_HOST=0.0.0.0
SERVER_PORT=3000                 # container internal; Docker maps to 3010 on host
ENVIRONMENT=development          # development | production
FRONTEND_URL=http://localhost:5055
TIMEOUT=30
```

## PostgreSQL

```
DB_HOST=localhost
DB_PORT=5440                     # host; container 5432
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME={{your_db_name}}
DB_SSLMODE=disable
DB_MAX_OPEN_CONNS=25
DB_MAX_IDLE_CONNS=5
```

## JWT

```
JWT_ISSUER=example.com
JWT_ACCESS_TOKEN_SECRET=         # auto-generated if empty
JWT_REFRESH_TOKEN_SECRET=
JWT_ACCESS_TOKEN_EXPIRY=15m
JWT_REFRESH_TOKEN_EXPIRY=168h    # or 720h with remember-me
```

## Redis

```
REDIS_HOST=localhost
REDIS_PORT=6389                  # host; container 6379. Disabled in compose by default.
REDIS_PASSWORD=
REDIS_DB=0
REDIS_EXPIRATION=300
```

## RabbitMQ

```
RABBITMQ_HOST=localhost
RABBITMQ_PORT=5682               # host; container 5672. Disabled by default.
RABBITMQ_USER=guest
RABBITMQ_PASSWORD=guest
RABBITMQ_EXCHANGE=main_event_bus
```

## MinIO

```
STORAGE_PROVIDER=minio           # minio | cloudinary | local
MINIO_ENDPOINT=localhost:9020
MINIO_ACCESS_KEY={{your_access_key}}
MINIO_SECRET_KEY={{your_secret_key}}
MINIO_BUCKET={{MINIO_BUCKET}}
MINIO_USE_SSL=false
MINIO_PUBLIC_URL=
MINIO_REGION=us-east-1
```

## SMTP

```
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_AUTH_EMAIL=
SMTP_AUTH_PASSWORD=              # app password
SMTP_FROM=noreply@example.com
SMTP_FROM_NAME={{PROJECT_NAME}}
SMTP_USE_TLS=true
```

## OAuth

```
GOOGLE_CLIENT_ID=
GOOGLE_CLIENT_SECRET=
GOOGLE_REDIRECT_URL=http://localhost:3010/api/auth/oauth2/google/callback
GOOGLE_ALLOWED_ORIGINS=http://localhost:5055

GITHUB_CLIENT_ID=
GITHUB_CLIENT_SECRET=
GITHUB_REDIRECT_URL=http://localhost:3010/api/auth/oauth2/github/callback
OAUTH_STATE_STRING=
```

## AES

```
AES_KEY=                         # 32 bytes
AES_IV=                          # 16 bytes
```

## CORS

```
CORS_ALLOWED_ORIGINS=http://localhost:5055,http://localhost:3010
```

## Cloudinary (optional fallback)

```
CLOUDINARY_CLOUD_NAME=
CLOUDINARY_API_KEY=
CLOUDINARY_API_SECRET=
CLOUDINARY_URL=
```

## Payment gateway (example: Midtrans)

```
MIDTRANS_SERVER_KEY=
MIDTRANS_CLIENT_KEY=
MIDTRANS_IS_PRODUCTION=false
```

## CAPTCHA (example: Turnstile)

```
CAPTCHA_ENABLED=true
TURNSTILE_SECRET_KEY=1x0000000000000000000000000000000AA  # public test key
TURNSTILE_VERIFY_URL=https://challenges.cloudflare.com/turnstile/v0/siteverify
```

## Migrations / seeders

```
RUN_MIGRATE=true                 # entrypoint auto-migrate
RUN_SEED=true                    # entrypoint auto-seed
```

## Generating secrets

```
make generate-secrets            # outputs .secrets.env with JWT + AES keys
```

## Related

- `backend/minio.md`, `backend/redis.md`, `backend/rabbitmq.md`, `backend/midtrans.md`
