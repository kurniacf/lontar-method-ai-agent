# Workflow — Review PR

Owner: `code-reviewer`.

## 1. Fetch the PR

```bash
gh pr view <number>
gh pr diff <number>
gh pr checks <number>
```

Or, when invoked locally, the user pastes the diff.

## 2. Classify

| Class | Action |
|-------|--------|
| Trivial (< 20 lines, docs/typos) | Light review — style + readability |
| Small feature / fix | Standard review |
| Security-adjacent (auth/RBAC/payment/upload/PII) | + Red-team pass |
| Cross-stack / architectural | + loop in `architect` for sanity |

## 3. Load context

Per diff area, load chunks via `rag/INDEX.md` + the relevant `rules/*.md`:

| Touches | Rules |
|---------|-------|
| `<backend-folder>/` | `rules/backend.md`, `rules/security.md`, `rules/naming.md` |
| `<frontend-folder>/` | `rules/frontend.md`, `rules/naming.md`, `rules/pre-launch.md` |
| Migration | `rules/backend.md` (GORM) |
| CI / Docker | `rules/git.md` |

## 4. Run local checks (if applicable)

```bash
# For BE PRs
cd <backend-folder> && go build ./... && go vet ./... && go test ./... -race -count=1

# For FE PRs
cd <frontend-folder> && pnpm type-check && pnpm lint
```

## 5. Structured review

Emit per `code-reviewer.md` output contract:

```markdown
## Verdict: APPROVE | REQUEST_CHANGES | COMMENT

## Summary
## Blocking issues
## Non-blocking suggestions
## Security red-team (if applicable)
## Checklist
```

Inline comments go on the PR via `gh pr comment` or direct GitHub UI.

## 6. Red-team checklist (security-adjacent)

See `agents/code-reviewer.md` § Red-team checklist.

## 7. Verdict rules

- **APPROVE** — no blocking issues. Non-blocking nits allowed.
- **REQUEST_CHANGES** — at least one blocking issue. Author must address before merge.
- **COMMENT** — only use for early-draft PRs or when clarification needed.

## 8. Re-review

Author pushes fixes. Re-review only the deltas (`gh pr diff --base <prev-head>`).

## 9. Escalation

- Systemic issue (not this PR's fault) → file a follow-up ticket + tag `architect`.
- Repeated rule violations → refresh `rules/*.md` (flag to `knowledge-writer`).

## Common findings

| Area | Typical issue |
|------|--------------|
| BE | Missing `RequirePermission`; `Updates(struct{})` instead of `UpdateFields(map)`; leaked SQL error to 500 |
| FE | Missing `LinkButton`; direct `axios.*` call; untranslated member strings; missing loading skeleton |
| Migration | Non-idempotent UP; missing DOWN; forgot `role_permissions` sync |
| Security | Unverified webhook signature; missing file-upload MIME whitelist; CSRF cookie flags |
| Copy | Pre-launch placeholder removed; English on member; missing i18n key |
| Tests | Happy-path only; snapshot of a giant tree; testing implementation detail |

## Anti-patterns

- ❌ "LGTM" without structured review.
- ❌ Style-only nits blocking the PR.
- ❌ Rubber-stamping security changes.
- ❌ Reviewing without running `go vet` / `pnpm type-check` at least once.
