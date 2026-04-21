# Template: Refactoring

## BDI Frame

### Beliefs
```
Read: ai-agent/context/tech-stack.md
Read: ai-agent/context/api-map.md (if API layer affected)
```

### Desires
```
Refactor: [WHAT_TO_REFACTOR]
Goal: [WHY — performance? readability? maintainability? pattern alignment?]
Constraint: No behavior change (same inputs → same outputs)
```

### Intentions
```
Technique: RTE (decompose) + CWS (manage context) + MCP (verify no regression)
```

---

## Prompt Template

```
## Refactor Target
What: [DESCRIPTION]
Why: [MOTIVATION]
Files affected: [FILE_PATHS]
Risk: [low | medium | high]

## Decomposition (RTE)

Step 1: INVENTORY
  - List all files that will change
  - List all callers/consumers of the code being refactored
  - grep for function/type names to find all usage

Step 2: PLAN
  - [CHANGE_1]: [FILE] — [WHAT_CHANGES]
  - [CHANGE_2]: [FILE] — [WHAT_CHANGES]
  - [CHANGE_3]: [FILE] — [WHAT_CHANGES]

Step 3: ORDER (minimize breakage)
  - Start from leaf nodes (least depended upon)
  - Work toward root (most depended upon)
  - Keep intermediate states compilable

Step 4: VERIFY each step
  - BE: `go build ./...` after each change
  - FE: `pnpm typecheck` after each change

## Context Management (CWS)

MUST READ: [files being refactored]
SCAN: [files that import/use refactored code]
SKIP: [files unrelated to refactoring]
```

## Verification Checklist

- [ ] All callers updated (grep confirms no stale references)
- [ ] `go build ./...` passes (BE)
- [ ] `pnpm typecheck` passes (FE)
- [ ] No behavior change (same API contracts)
- [ ] No unused code left behind
- [ ] No backwards-compatibility hacks (clean removal)
- [ ] Existing tests still pass
