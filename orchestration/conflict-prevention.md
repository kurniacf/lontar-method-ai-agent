# Conflict Prevention Rules

> Prevent file conflicts during parallel development.

## Golden Rules

1. **One owner per file at a time**. If Terminal A is editing `route.go`, Terminal B must wait.
2. **Domain boundaries**. Respect domain ownership (see parallel-tasks.md).
3. **Contract-first**. Agree on API contracts before implementing.
4. **Commit often**. Small, focused commits reduce merge conflicts.
5. **Pull before editing shared files**. Always `git pull` before touching conflict-prone files.

## Conflict-Prone Files & Protocol

### Backend

| File | When Edited | Protocol |
|------|-------------|----------|
| `internal/delivery/http/route/route.go` | Adding new endpoints | Add routes at END of function, one terminal at a time |
| `internal/infrastructure/container.go` | Adding new dependencies | Add to END of relevant section, one terminal at a time |
| `cmd/seed/main.go` | Adding new seeder | Add call at END of main(), one terminal at a time |
| `go.mod` / `go.sum` | Adding dependencies | Run `go mod tidy` after pull to resolve |

### Frontend

| File | When Edited | Protocol |
|------|-------------|----------|
| `src/app/providers.tsx` | Adding new providers | Rarely changed, coordinate |
| `src/middleware.ts` | Adding new public routes | Add to array, one terminal at a time |
| `src/store/index.ts` | Adding new Redux slice | Rarely changed |
| `package.json` | Adding dependencies | Run `pnpm install` after pull |

### Shared

| File | When Edited | Protocol |
|------|-------------|----------|
| `KNOWLEDGE*.md` | Documentation updates | Update at end of session, not during |
| `ai-agent/context/*.md` | Status updates | Update at end of session |

## Safe Patterns (No Conflicts)

These never conflict because each domain has its own files:
- Entity files (one per entity)
- Repository files (one per domain)
- UseCase files (one per domain)
- Handler files (one per domain)
- Page directories (one per route)
- Hook files (one per domain)
- Service files (one per domain)
- Type files (one per domain)

## If Conflict Occurs

```bash
# Pull and attempt auto-merge
git pull origin [branch]

# If conflict:
# 1. Open conflicted file
# 2. Both additions are usually additive (both add routes/dependencies)
# 3. Keep BOTH additions, remove conflict markers
# 4. Test: make dev (BE) or pnpm dev (FE)
# 5. Commit merge resolution
```
