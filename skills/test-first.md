# Skill — Test-First (TDD)

## Cadence

1. **Red** — write a failing test that names the behaviour.
2. **Green** — smallest change to make it pass.
3. **Refactor** — improve structure, test still green.

Every feature adds at least **1 happy-path + 1 error-path** test per layer we touch.

## Go (backend)

### Framework

- `testing` + `testify/assert` + `testify/require`.
- Table-driven tests preferred.
- `httptest` for handler integration tests.

### Folder convention

`<backend-folder>/internal/<layer>/<name>_test.go` alongside the file under test.

### Repository tests

- Use a real Postgres via dockertest OR a DB set up by `make up` + a separate test database.
- Never mock GORM — GORM's query behaviour is part of the contract.
- Setup: transaction per test → rollback in `t.Cleanup()`.

### UseCase tests

- Mock repository + gateway interfaces. Generate mocks with `mockery` or write thin fakes.
- Keep assertions on outcomes (returned DTOs, side effects), not on mock call counts.

### Handler tests

```go
router := gin.New()
router.POST("/users", handler.CreateUser)

w := httptest.NewRecorder()
req := httptest.NewRequest("POST", "/users", bytes.NewReader(body))
req.Header.Set("Authorization", "Bearer "+token)
router.ServeHTTP(w, req)

require.Equal(t, 201, w.Code)
```

## TS (frontend)

### Framework

- **Vitest** + **React Testing Library** for unit + component.
- **Playwright** for e2e (happy-path smoke only).

### What to test

| Layer | Test |
|-------|------|
| Services (Axios) | Mock server (MSW); assert request body (snake_case), response unwrap |
| Hooks (TanStack) | `renderHook` + QueryClientProvider; happy + error paths |
| Components | Render + interaction (user-event); a11y via `axe-core` |
| Redux slices | Pure reducers + selectors directly; thunks via store setup |
| Pages | Integration test with MSW; golden path only |
| e2e | Critical flows: login, checkout (manual bank), enrolment check |

### Avoid

- ❌ Snapshot tests for anything but very small pure components.
- ❌ Testing implementation details (hook internal state).
- ❌ Over-mocking — prefer MSW for network, real Redux/QueryClient for state.

## Shared rules

- Every test has a clear name: `Test<Unit>_<Condition>_<ExpectedOutcome>`.
- Error-path tests must assert both the error and that side effects didn't occur.
- Flaky tests → mark `t.Skip()` + open a ticket; don't retry-loop.

## Commands

```
# Backend
cd <backend-folder> && go test ./... -race -count=1

# Frontend unit
cd <frontend-folder> && pnpm test

# Frontend e2e
cd <frontend-folder> && pnpm e2e
```

## Related

- `skills/code-design.md`
- `rules/backend.md` (GORM test caveats)
