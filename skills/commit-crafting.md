# Skill — Commit Crafting

## Format (conventional commits — enforced by commitlint)

```
<type>(<scope>): <short imperative summary>

<optional body — wrap at 72 chars>

<optional footer — e.g. Closes #123, BREAKING CHANGE: …>
```

## Allowed types (enforced)

`feat`, `fix`, `docs`, `chore`, `style`, `refactor`, `ci`, `test`, `perf`, `revert`, `build`.

## Allowed scopes

`auth`, `training`, `user`, `admin`, `dashboard`, `instructor`, `marketplace`, `ui`, `config`, `deps`, `editor`, `quiz`, `i18n`, `class`, `certificate`, `syllabus`, `audit`.

Add a new scope only if a genuinely new top-level domain appears. Update `commitlint.config.js` if so.

## Rules

- **Imperative mood.** "add payment webhook" not "added" or "adds".
- **No trailing period** in the summary.
- **≤ 72 chars** in the subject.
- **Body explains the why**, not the what (diff shows what).
- **One logical change per commit.** If the scope pulls in two domains, split.

## Good examples

```
feat(certificate): add bulk generation endpoint
fix(marketplace): prevent duplicate enrollments on webhook retry
refactor(ui): extract DataTable column helpers
chore(deps): bump @tanstack/react-query to 5.30
docs(api): document Midtrans webhook signature verification
```

## Bad examples

```
Update stuff                      # no type/scope, vague
feat: did the things              # imperative but vague
feat(auth): ADD OAUTH login.      # caps + period
fix(Marketplace): fix bug         # scope uppercase, "fix bug" says nothing
```

## Breaking changes

If your change breaks a public API, add `!` after the scope AND a `BREAKING CHANGE:` footer:

```
feat(api)!: rename /orders/:id to /orders/code/:code

BREAKING CHANGE: old /orders/:id (by UUID) is removed. Use /orders/code/:code.
Migration: …
```

## Co-authoring

When pair-programming with AI, keep standard `Co-Authored-By:` tag:

```
Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
```

## After committing

- Verify hook passed (`pre-commit` runs `lint-staged`).
- If the hook failed, do NOT `--amend`. The commit didn't happen. Fix, re-stage, create a new commit.

## Related

- `skills/pr-description.md` — PR body format.
- `rules/git.md` — branch naming and PR flow.
