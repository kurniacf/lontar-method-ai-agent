# Rules — Git

## Branches

- **Main** = `main` (production target, manual deploy gate).
- **Dev branches** = `dev_<short-name>` — auto-deploy to `{branch}_training-{fe,be}.example.com`.
- **Feature branches** = `<type>/<scope>-<short-desc>`:
  - `feat/certificate-bulk-generate`
  - `fix/marketplace-webhook-dedupe`
  - `refactor/ui-datatable-columns`
- **Never push directly to `main`.** PR only.

## Commits

See `skills/commit-crafting.md`. Summary:

- Format: `<type>(<scope>): <short imperative summary>`.
- ≤ 72 chars subject. No trailing period.
- Body explains *why* (diff shows *what*).
- One logical change per commit.
- `BREAKING CHANGE:` footer for breaks.

### Commits checkpoint in long tasks

Workflows like `new-feature.md` checkpoint-commit after each step. Easier to bisect, easier to revert.

## Pull requests

See `skills/pr-description.md`. Summary:

- Title ≤ 70 chars, matches top-of-branch commit style.
- Body sections: Summary / Changes / Screenshots / Test plan / Related.
- Screenshots **mandatory** for `<frontend-folder>/**` changes.
- Test plan **executable steps** (not "I tested it").

## Hooks

- **pre-commit** — `lint-staged` runs ESLint + Prettier on staged files.
- **commit-msg** — `commitlint` enforces conventional commit format.
- **pre-push** — blocks direct push to `main` / `master`, runs lint.

**Never `--no-verify`.** If a hook fails, fix the cause.

## Force push

- **NEVER** to `main` or `dev_*`.
- `feature/*` branches — OK for your own branch pre-merge, with `--force-with-lease` preferred.

## Merge strategy

- **Squash merge** for feature PRs → keeps `main` history linear.
- **Merge commit** for release branches (`dev_*` → `main`) — preserve commit boundaries.

## Tags + releases

- Semver: `vX.Y.Z`.
- Tagged on `main` after successful deploy + smoke test.
- Release notes at `docs/releases/vX.Y.Z.md`.

## Rebasing

- **Rebase local feature branches** onto latest dev/main before opening PR — clean history.
- `git rebase -i` is fine for squashing local commits.
- NEVER interactive-rebase a branch that others are using.

## Co-authoring (AI pair-programming)

```
Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
```

Standard trailer when AI participated. Keep it.

## Amending

- `--amend` OK for your own local commit not yet pushed.
- **Do NOT `--amend`** after hook failure (hook failure = commit didn't happen → amending alters the *previous* commit).
- Prefer creating a new fix-up commit + squash later.

## Files to never commit

- `.env`, `.env.local`, `.env.production` (keep `.env.example`).
- `.secrets.env`.
- `node_modules/`, `.next/`, `bin/`.
- IDE folders: `.idea/` (partial — some project files are committed per KurniaCF), `.vscode/*` except `launch.json`.
- OS junk: `.DS_Store`, `Thumbs.db`.

`.gitignore` already handles these. If something slips in, remove + ignore + commit.

## Submodules

None. Monorepo only.

## Permissions

- Repository write: team only.
- Branch protection on `main`: PR required, status checks required, force push denied.

## Anti-patterns

- ❌ `--no-verify`.
- ❌ Directly pushing to `main`.
- ❌ Committing secrets.
- ❌ Rebasing shared branches.
- ❌ Empty commits (`commit --allow-empty`) except for CI triggers.
- ❌ Non-conventional commit subjects.
