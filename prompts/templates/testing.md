# Template: Testing

## BDI Frame

### Beliefs
```
Read: ai-agent/context/tech-stack.md
```

### Desires
```
Test: [FEATURE/FILE to test]
Type: [unit | integration | e2e]
Stack: [FE | BE | BOTH]
```

### Intentions
```
Technique: HTD (decompose test cases into tree)
```

---

## Prompt Template

```
## Test Target
Feature: [FEATURE_NAME]
Files under test: [FILE_PATHS]
Type: [unit | integration | e2e]

## Test Plan (HTD decomposition)

### Backend Tests (Go)
Location: alongside source files (*_test.go)
Run: `cd <backend-folder> && make test`

Test tree:
├── [UseCase/Handler Name]
│   ├── Happy path
│   │   ├── [TEST_CASE_1: valid input → expected output]
│   │   └── [TEST_CASE_2: valid variant → expected output]
│   ├── Error paths
│   │   ├── [TEST_CASE_3: invalid input → validation error]
│   │   ├── [TEST_CASE_4: not found → 404]
│   │   └── [TEST_CASE_5: unauthorized → 401/403]
│   └── Edge cases
│       ├── [TEST_CASE_6: empty list → empty array]
│       ├── [TEST_CASE_7: duplicate → conflict error]
│       └── [TEST_CASE_8: concurrent access → no race]

### Frontend Tests (if applicable)
Location: alongside source files (*.test.tsx)
Run: `cd <frontend-folder> && pnpm test` (if configured)

Test tree:
├── [Hook/Component Name]
│   ├── Renders correctly
│   ├── Loading state shown
│   ├── Error state shown
│   ├── Empty state shown
│   ├── User interaction → expected behavior
│   └── API mock → correct data display
```

## BE Test Patterns (Go + Gin)

```go
// UseCase test pattern
func TestUserUseCase_Create(t *testing.T) {
    // Setup: mock repo
    // Act: call usecase method
    // Assert: check result + repo interactions
}

// Handler test pattern (HTTP)
func TestUserHandler_List(t *testing.T) {
    // Setup: gin test context, mock usecase
    // Act: make HTTP request
    // Assert: check status code + response body
}
```

## Verification Checklist

- [ ] All happy paths covered
- [ ] All error paths covered
- [ ] Edge cases covered (nil, empty, zero, max)
- [ ] No test pollution (each test is independent)
- [ ] `make test` passes
- [ ] No flaky tests (deterministic)
