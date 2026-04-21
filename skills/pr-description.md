# Skill — PR Description

## Template (enforced)

```markdown
## Summary
- <bullet 1: the why>
- <bullet 2: the what>
- <bullet 3: notable trade-offs>

## Changes
- BE: <if any — short list>
- FE: <if any — short list>
- DB: <migration number + brief effect>

## Screenshots / recordings
<for UI changes — before/after or a short video>

## Test plan
- [ ] `cd <backend-folder> && make test && go vet ./...`
- [ ] `cd <frontend-folder> && pnpm type-check && pnpm lint`
- [ ] Manual: <steps to verify in browser / curl>

## Related
Closes #<ticket>
Depends on #<PR>

🤖 Generated with [Claude Code](https://claude.com/claude-code)
```

## Rules

- **Title** = one-line conventional commit (see `commit-crafting.md`). Capped at 70 chars.
- **Summary** = 1-3 bullets, ≤ 80 words total. Focus on *why*.
- **Test plan** must have executable steps, not "I tested it".
- **Screenshots** mandatory for any `frontend/**` change.
- **DB migrations** must call out the migration number AND the down-path.

## Branch naming

`<type>/<scope>-<short-desc>` using the same types/scopes as commits.

Examples:
- `feat/certificate-bulk-generate`
- `fix/marketplace-webhook-dedupe`
- `refactor/ui-datatable-columns`

## PR targets

| From | To | Policy |
|------|----|--------|
| `feature/*` or `fix/*` | `dev_<branch>` or `main` | Dev auto-deploys; main requires manual deploy gate |
| `dev_*` | `main` | Manual, usually via release-prep workflow |

## Review requirements

- ≥ 1 approving review.
- Red-team pass (code-reviewer agent w/ Opus) for anything security-adjacent: auth, RBAC, payment, file upload.
- CI green.

## Anti-patterns

- ❌ "Update code" / "Fix bug" titles.
- ❌ Empty test plan.
- ❌ Screenshots missing for UI work.
- ❌ Multiple unrelated changes in one PR (split).
- ❌ `--no-verify` / skipping hooks.

## Related

- `workflows/review-pr.md`
- `skills/commit-crafting.md`
