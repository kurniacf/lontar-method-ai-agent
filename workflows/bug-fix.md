# Workflow — Bug Fix

Owner: `debugger` first (diagnosis), then `backend-engineer` / `frontend-engineer` (fix).

## 1. Capture (debugger)

- Ask for repro steps, expected vs actual, env, logs, time.
- Read `rag/INDEX.md`; load 1-2 chunks matching the symptom area.

## 2. Reproduce

- Confirm locally. If you can't repro, don't fix speculatively — ask for more info.
- Write down the steps (you'll test the fix against them).

## 3. Bisect (if a regression)

```bash
git bisect start
git bisect bad HEAD
git bisect good <known-good-sha>
# Check each commit, mark good/bad, git will print the first-bad commit.
git bisect reset
```

## 4. Root-cause doc

Debugger writes:

```markdown
## Incident
## Reproduction
## Root cause (file:line)
## Evidence (log, query result, first-bad commit)
## Fix proposal (owner: backend-engineer | frontend-engineer)
## Regression test
```

## 5. Fix (engineer)

- **Minimum-surface change.** No drive-by refactors.
- If root cause is systemic, file a follow-up ADR; fix the symptom here.
- Add the regression test FIRST — confirm it fails against the broken code, passes against the fix.

## 6. Gates

Same as `workflows/new-feature.md` §3 + §5 for the touched stack.

## 7. Code review

`code-reviewer` — especially strict on the regression test (must exercise the exact root cause).

## 8. Knowledge

If the bug exposes a missing detail in the chunks, `knowledge-writer` patches.

## 9. PR

Commit style: `fix(<scope>): <short description>`.

Body follows `skills/pr-description.md`. MUST include:
- Root-cause link / summary.
- Regression test name + file.
- Any user-impact note for the changelog.

## Severity triage

| Severity | Response | Example |
|----------|----------|---------|
| P0 — prod down / data loss | Drop everything, fix in hours | Login 500s globally |
| P1 — prod impaired | Fix within 1 day | Payment webhook occasionally fails |
| P2 — non-blocking bug | Normal flow, next release | Broken pagination on one page |
| P3 — cosmetic / rare | Backlog | Icon mis-aligned at 320 px |

## Anti-patterns

- ❌ Fixing without reproducing.
- ❌ Combining bug-fix + refactor in one commit.
- ❌ Skipping the regression test "because it's obvious."
- ❌ Closing the PR silently — always summarise for future archaeology.
