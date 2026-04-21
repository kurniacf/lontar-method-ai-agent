# Dynamic Task Meta-Framing (DTM)

> Adapt your approach dynamically based on the task type, complexity, and constraints.

## When to Use
- At the start of any task to choose the right approach
- When the initial approach isn't working
- When task scope changes mid-execution

## Format
```
CLASSIFY TASK:
  Type: [feature | bugfix | refactor | integration | testing | review]
  Scope: [single-file | multi-file | cross-stack | system-wide]
  Risk: [low | medium | high]
  Familiarity: [known-pattern | novel]

SELECT APPROACH:
  Based on classification → pick techniques + template

ADAPT IF NEEDED:
  If stuck → re-classify and try different approach
```

## Decision Matrix

| Type | Scope | Risk | Approach |
|------|-------|------|----------|
| feature | single-file | low | CoT only |
| feature | multi-file | medium | CoT + HTD |
| feature | cross-stack | high | M-CoT + HTD + MCP |
| bugfix | single-file | low | CoT |
| bugfix | multi-file | medium | CoT + MCP (verify root cause) |
| bugfix | cross-stack | high | M-CoT + MCP |
| refactor | multi-file | medium | RTE + CWS |
| refactor | system-wide | high | RTE + CWS + MCP |
| integration | cross-stack | medium | M-CoT + CWS |
| testing | any | low | HTD (decompose test cases) |
| review | any | low | MCP (self-evaluate) |

## the target project Example: Task Classification

```
User says: "Fix the issue where admin can't delete a training that has enrollments"

CLASSIFY:
  Type: bugfix
  Scope: multi-file (handler + usecase + possibly entity)
  Risk: medium (deletion logic, data integrity)
  Familiarity: known-pattern (soft delete exists)

APPROACH:
  1. CoT: Trace the deletion flow step by step
     handler.Delete → usecase.Delete → repository.SoftDelete
  2. MCP: Before implementing, check assumptions
     - Is it a soft delete or hard delete? (soft — check is_deleted field)
     - Should we cascade to enrollments? (no — just prevent deletion if active enrollments)
     - What does the FE show when delete fails? (toast error from API response)
  3. Implement fix in usecase (check active enrollments before allowing delete)
  4. MCP: Verify edge cases (what if enrollment is completed? suspended?)
```
