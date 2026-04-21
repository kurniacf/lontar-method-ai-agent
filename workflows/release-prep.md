# Workflow — Release Prep (Pre-Deploy)

Owner: `devops-engineer` → final review by `architect`.

## 0. Scope confirmation

Release candidate = merged commits since the last prod tag.

```bash
git log v<last>..HEAD --oneline --no-merges
```

Split by area (auth / training / marketplace / etc.). Anything surprising? Escalate.

## 1. Env var audit

- Diff `.env.example` vs current `.env.production.example`.
- Any new vars? Ensure ops/deploy team has them.
- Secrets (JWT, AES, SMTP, OAuth, Midtrans) — verify rotation policy up to date.

## 2. Migrations

```bash
# Dev
cd <backend-folder>
make migrate-status
make migrate-up

# Prod (plan)
# Will run via container entrypoint.sh with RUN_MIGRATE=true
```

- Confirm each new migration has DOWN tested locally.
- For any migration touching > 10k rows, plan a maintenance window.
- Verify migration sequence matches `rag/chunks/backend/migrations.md`.

## 3. Data integrity

- **Seed users** are NOT in prod DB (or are disabled).
- Audit log not truncated.
- No test-only tables remain.

## 4. Build + image

```bash
# Backend
cd <backend-folder>
make build
docker build -t <backend-folder>:v<tag> .
# Trivy scan (via GitLab CI); fail on HIGH/CRITICAL unless mitigated

# Frontend
cd <frontend-folder>
pnpm install --frozen-lockfile
pnpm build
docker build -t <frontend-folder>:v<tag> \
  --build-arg NEXT_PUBLIC_API_URL=https://api.example.com/api \
  --build-arg NEXT_PUBLIC_APP_URL=https://app.example.com \
  --build-arg NEXT_PUBLIC_APP_NAME="the original showcase project" \
  --build-arg NEXT_PUBLIC_APP_ENV=production \
  --build-arg NEXT_PUBLIC_GOOGLE_OAUTH_URL=https://api.example.com/api/auth/oauth2/google \
  --build-arg NEXT_PUBLIC_GITHUB_OAUTH_URL=https://api.example.com/api/auth/oauth2/github \
  --build-arg NEXT_PUBLIC_STORAGE_URL=https://storage.example.com/{{MINIO_BUCKET}} \
  --build-arg NEXT_PUBLIC_MIDTRANS_CLIENT_KEY=<prod-client-key> \
  --build-arg NEXT_PUBLIC_MIDTRANS_ENV=production \
  .
```

## 5. MinIO / storage

- Bucket `{{MINIO_BUCKET}}` exists.
- Public-read policy applied to the nine documented prefixes.
- Storage size under budget — purge old exports if needed.

## 6. Third-party keys

| Service | Env var | Verify |
|---------|---------|--------|
| Midtrans (prod) | `MIDTRANS_SERVER_KEY`, `MIDTRANS_CLIENT_KEY`, `MIDTRANS_IS_PRODUCTION=true` | Webhook URL whitelisted in Midtrans dashboard |
| Google OAuth | Client ID + secret | Redirect URI matches prod domain |
| GitHub OAuth | Client ID + secret | Redirect URI matches prod domain |
| Cloudflare Turnstile | Site key + secret | Prod keys, not test |
| SMTP | From + password | App-specific password not expired |

## 7. Pre-launch flags

- Pricing still **a pre-launch placeholder** (unless this release is the launch).
- Landing stats still **"Segera"** (unless launch).
- Confirm with KurniaCF before flipping.

## 8. Smoke tests (post-deploy)

```
GET  https://api.example.com/api/health         → 200
POST https://api.example.com/api/auth/login     → real admin token
GET  https://app.example.com                        → renders landing
```

Manual clickthrough:
- Login → dashboard redirect.
- Public training catalog loads.
- Admin user list loads + export works.
- Sample checkout (cancel before pay) succeeds.
- Certificate verify for an issued cert returns `issued`.

## 9. Rollback plan

- Previous container image tag recorded.
- `make migrate-down` for each forward migration documented.
- DB backup taken pre-deploy.

## 10. Release notes

`docs/releases/vX.Y.Z.md` with:
- Highlights.
- Breaking changes.
- Migration notes (if any customer action).
- Known issues.

## 11. Tag + deploy

```bash
git tag v<X.Y.Z>
git push origin v<X.Y.Z>
# GitLab CI `deploy_prod` job is manual — trigger after verification
```

## Post-deploy

- Monitor `/api/health` + error rates for 30 min.
- Announce in ops channel.
- Update `rag/chunks/overview/status.md` if mode changes (e.g. launch flip).
