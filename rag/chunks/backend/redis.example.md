---
source: KNOWLEDGE-BACKEND.md
sections: "§ Redis Cache Keys"
last_synced: YYYY-MM-DD
tokens_estimate: 500
related: [auth-rbac, env-vars]
---

# Redis

> **Example chunk.** Populate with your key catalogue + TTLs.

Service: `internal/gateway/cache/redis.go`. Client: `go-redis/v9`.

## Config

- Host / port: `REDIS_HOST` / `REDIS_PORT` (default `6389` host, `6379` container).
- DB: 0.
- Default TTL: `REDIS_EXPIRATION` (default 300 s).
- **Note:** Redis is commented out in the local `docker-compose.yml` by default. Enable when testing RBAC caching or rate limits.

## Cache keys

| Key pattern | TTL | Purpose |
|-------------|-----|---------|
| `role_perms:{roleID}` | 5 min | Permission list for RBAC. Invalidated by `AssignPermissions`. |
| `otp:{purpose}:{identifier}` | 5 min | OTP code (identifier = email). |
| `otp_cooldown:{purpose}:{identifier}` | 60 s | Send cooldown per user. |
| `otp_attempts:{purpose}:{identifier}` | 30 min | Attempt counter (max 5). |
| `rate_limit:{key}` | variable | Generic INCR-based rate limiter. |

`purpose` ∈ `email_verify` / `reset_password`.

## API

```go
redisService.Set(ctx, key, value, ttl)
redisService.Get(ctx, key)
redisService.Delete(ctx, key)
redisService.DeletePattern(ctx, pattern)  // role_perms:*
redisService.Incr(ctx, key)
redisService.Expire(ctx, key, ttl)
```

## Graceful shutdown

`main.go` closes Redis on SIGTERM / SIGINT.

## When Redis is unavailable

- RBAC still works (falls back to DB query — just slower, no cache).
- OTP **will not work** (state is in Redis).
- Ensure Redis is enabled in any environment where OTP is required.

## Related

- `backend/auth-rbac.md` — RBAC cache flow
- `backend/env-vars.md` — Redis env variables
