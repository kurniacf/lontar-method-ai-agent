# Skill — Refactor Safely

Any refactor touching > 20 lines or > 1 file follows this.

## Checkpoints (commit between each)

1. **Baseline** — current state builds + all tests pass.
   - `cd <backend-folder> && go test ./... && go vet ./...`
   - `cd <frontend-folder> && pnpm type-check && pnpm test` (if tests exist)
2. **Characterisation tests** — add tests covering current behaviour if missing. Commit.
3. **Extract-in-place** — pull the target into a helper without changing callers. Commit.
4. **Replace usage** — update callers one at a time. Commit after each batch of ≤ 5 files.
5. **Delete dead code** — remove old implementation. Commit.
6. **Final build + test.** Commit.

## Rules

- **Never** change public API shape in the same commit as a refactor. Split into (1) internal refactor, (2) API rename with a shim, (3) shim removal.
- **Preserve behaviour.** If you change behaviour, that's a feature/bugfix commit — separate from the refactor.
- **No cosmetic changes in refactor commits.** No whitespace-only edits mixed with logic moves.
- **Keep imports tidy** but only in files you're already touching.

## Go-specific

- `go build ./...` before and after.
- `gofmt -s -w .` once after the refactor, as its own commit.
- If an interface changes, regenerate Swagger: `make swagger`.
- If you touch a repository signature, update both the IoC container and every usecase that depends on it.

## TS-specific

- `pnpm type-check` before every commit, not just at the end.
- If a hook's return shape changes, grep callers: `Grep(pattern: "useCreateUser\(")` then update each.
- Keep Redux slice state shape **stable** across a single PR — migration of persisted state is a separate PR.

## When to stop & revert

- Tests that were green become red → revert to last green commit, bisect.
- Build breaks across multiple packages → revert; propose a smaller slice.
- Reviewer flags > 3 concerns → pause, rewrite the plan, resubmit.

## When to escalate to architect

- Refactor crosses layers (handler ↔ repo, page ↔ service).
- Refactor introduces a new abstraction or interface.
- Refactor changes > 10 files.

## Related

- `skills/code-design.md` — SOLID guardrails.
- `skills/test-first.md` — characterisation-test flow.
