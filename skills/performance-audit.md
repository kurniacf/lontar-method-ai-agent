# Skill — Performance Audit

Run before releases and when a perf regression is reported.

## Backend

### Profiling

```bash
# CPU profile
curl -o cpu.prof http://localhost:3010/debug/pprof/profile?seconds=30
go tool pprof cpu.prof

# Heap
curl -o heap.prof http://localhost:3010/debug/pprof/heap
go tool pprof heap.prof
```

(Enable `net/http/pprof` in dev only — don't ship to prod.)

### Database

- Turn on `LOG_LEVEL=debug` in GORM to see queries.
- Look for:
  - N+1 queries: if you see `SELECT * FROM foos WHERE id = $1` repeated with different IDs, add `.Preload(...)`.
  - Missing indexes: any query ≥ 50 ms on a table > 10k rows is suspect. `EXPLAIN ANALYZE` in psql.
  - `SELECT * FROM ...` without `WHERE is_deleted = false` on soft-deletable tables (leaking).
- `CountByX` endpoints: ensure COUNT indexes on filtered columns.

### Redis

- RBAC cache miss ratio — instrument `role_perms:{id}` lookups. Warm cache on startup if needed.
- OTP: `otp:{purpose}:{identifier}` should have < 5ms p99.

### MinIO

- Avatar / material uploads: ensure `PutObject` uses appropriate `ContentType` (Content-Disposition matters for PDF downloads).
- Cold-start the presigned URL path if you see `GET /minio/...` 401s.

### Middleware

- Audit logger must be async — if any handler waits on `LogFromGin`, it's wrong.
- CORS preflight cache: `Access-Control-Max-Age: 43200` (12h) is set.

## Frontend

### Lighthouse / Web Vitals

Targets (production build):

| Metric | Goal |
|--------|------|
| LCP | < 2.5 s |
| FID / INP | < 200 ms |
| CLS | < 0.1 |
| Lighthouse Performance | ≥ 90 on landing |
| Lighthouse Accessibility | ≥ 95 |

### Common FE regressions

- Massive client bundles from `import * as …`. Use named imports; check `next.config.js` `optimizePackageImports`.
- `"use client"` on pages that don't need it → kills SSR benefits.
- Uncached network requests → ensure TanStack `staleTime` > 0 for data that doesn't change often.
- Unoptimised images: use `next/image` with `sizes` prop. No raw `<img>` in member/public UI.
- Fonts: Plus Jakarta Sans must be loaded via `next/font` (layout already does this).

### Bundle analysis

```bash
cd <frontend-folder> && ANALYZE=true pnpm build
# Then visit the generated bundle-analyzer HTML
```

Check for:
- Moment/date-fns alternatives — we don't need `date-fns` alongside Tailwind's `Intl`.
- Duplicate React due to transitive deps.
- Big icon libraries imported whole — always tree-shaken named imports for `lucide-react`.

## Checklist per audit

- [ ] Run BE test suite, measure time (track over time).
- [ ] Lighthouse on `/`, `/pelatihan`, `/login`, `/dashboard` — record scores.
- [ ] DB query log scan — no N+1 on listing endpoints.
- [ ] Redis hit ratio for RBAC > 80 %.
- [ ] Bundle size diff vs previous release.
- [ ] No new `any` / `// @ts-ignore` introduced.

## Output

Write findings to `ai-agent/.scratchpad.md` as a short report:

```
BE
- /admin/classes/stats: 420ms p95 — suspect COUNT without index on status
- ...

FE
- /pelatihan bundle +40KB due to moment — swap for Intl
- Lighthouse landing: 78 (was 91) — LCP regressed, investigate hero image
```

Then hand off fixes to `backend-engineer` / `frontend-engineer`.

## Related

- `rag/chunks/backend/redis.md` (cache keys)
- `rules/backend.md` (GORM gotchas)
