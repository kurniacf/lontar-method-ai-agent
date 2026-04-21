# Rules — Security (non-negotiable)

Security-adjacent changes → **red-team pass by `code-reviewer`** before merge.

## Authentication

1. **JWT secrets in env** — `JWT_ACCESS_TOKEN_SECRET`, `JWT_REFRESH_TOKEN_SECRET`. Never committed.
2. **Bcrypt cost ≥ 12** for password hashing.
3. **Access token 15 min** default. Refresh 7d (30d with remember-me).
4. **Refresh rotation** — new pair on refresh; old refresh `is_revoked`.
5. **Multi-tab logout** — FE listens `storage` event on `access_token` key.
6. **OAuth state token** (`OAUTH_STATE_STRING`) — prevents CSRF on callback.

## Authorisation

7. **Every admin route** has `RequirePermission(...)` OR `RequireMinHierarchy(...)`. `RequireAuth()` alone is NOT enough.
8. **Hierarchy rule** — users can only modify targets with **lower** hierarchy level.
9. **Ownership check** on member-scoped endpoints (orders, enrollments, certificates) — usecase verifies `userID == resource.UserID`.
10. **Role permissions cached in Redis** (`role_perms:{roleID}`, 5-min TTL). Invalidate on `AssignPermissions`.

## Input validation

11. **Validate at usecase boundary**, not handler. Return `appErrors.ErrInvalidInput` → 400.
12. **UUID params** — `uuid.Parse()` returns error → 400.
13. **Resource existence + ownership checked BEFORE other work.**
14. **Numeric bounds** — page ≤ 100; per_page ≤ 100; file sizes per `rag/chunks/backend/minio.md`.

## SQL injection prevention

15. **Parameterised queries only.** Never `fmt.Sprintf` into SQL.
16. **GORM builders preferred** over raw SQL. If raw needed (`db.Raw(...)`), still parameterise.

## XSS / HTML injection

17. **Tiptap output sanitised** via `dompurify` on FE render.
18. **Never render user content via `dangerouslySetInnerHTML`** directly — always through `<ContentRenderer>`.
19. **HTML email templates** — server-side-rendered; user input escaped via Go template auto-escape.

## CSRF / CORS

20. **CORS allow-list** from `CORS_ALLOWED_ORIGINS` — exact origin match.
21. **Cookies**: `Secure` (prod) + `HttpOnly` where applicable + `SameSite=Lax`.
22. **`withCredentials: true`** on Axios — paired with strict CORS.

## File upload

23. **Size limit enforced** in usecase, not just middleware.
24. **MIME whitelist** per content type. See `rag/chunks/backend/minio.md`.
25. **Magic-bytes sniff** for images (avatars do this).
26. **No path traversal** — filenames rebuilt from UUID; user-supplied name stored as metadata only.
27. **Store paths RELATIVE** in DB; resolve via `media.ResolveStorageURL()` on response.

## Payment / webhook

28. **Midtrans webhook signature verified** — SHA-512 of `order_id + status_code + gross_amount + server_key`. Rejected before any state change.
29. **Idempotent webhook handling** — duplicate notifications must not double-enroll.
30. **Never expose server keys** to FE. `MIDTRANS_SERVER_KEY` ≠ `MIDTRANS_CLIENT_KEY`.

## Rate limiting

31. **Login + OTP + reset-password** rate-limited via Redis INCR keys.
32. **OTP**: 5 attempts / 30 min, 60s send cooldown.

## Logging / PII

33. **Never log passwords, tokens, full card numbers, full emails in plaintext.**
34. **Hash or truncate PII** in activity logs (e.g. `user_X***@example.com`).
35. **Audit log sensitive actions** — ban, role change, refund, verify-payment, bulk ops.

## Third-party secrets

36. **Secrets via env vars or secret manager** — never in code, never in git.
37. **`make generate-secrets`** for dev only — prod uses ops-managed secrets.
38. **Rotate on suspected exposure** — document rotation cadence.

## Error disclosure

39. **5xx responses** return a generic message; details only in logs.
40. **No stack traces to client** in production (check `ENVIRONMENT=production` path).
41. **No SQL error strings** surfaced to users — mapped to user-friendly messages.

## Dependency hygiene

42. **`trivy` / `gitlab-ci` scans fail on HIGH/CRITICAL** — must mitigate before merge.
43. **`pnpm audit` + `go list -m -u all`** audited each release.
44. **No unpinned deps** — lockfiles committed.

## Red-team questions (code-reviewer asks)

Before approving anything security-adjacent, answer:
- Can another user access this resource by guessing the ID?
- Does the error message reveal whether the resource exists?
- Does the log line capture PII?
- Is there a rate limit?
- What happens if the webhook fires twice?
- What happens if the JWT is expired between login and the first request?
- Can I upload a `.php` file with `image/jpeg` MIME?
- Can I pass `../../etc/passwd` as a filename?
