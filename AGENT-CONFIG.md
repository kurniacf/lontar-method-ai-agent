# Agent Configuration — BDI Framework

## Belief Sources

| Belief | Source File | When to Load |
|--------|------------|-------------|
| Project status | `context/project-state.md` | Every session |
| Tech stack | `context/tech-stack.md` | When writing code |
| API mapping | `context/api-map.md` | When working on BE endpoints or FE services |
| Integration status | `context/integration-status.md` | When wiring FE↔BE |

## Desire → Intention Mapping

| Desire (Task Type) | Intention (Template) | Techniques | Priority Context |
|--------------------|--------------------|------------|-----------------|
| New feature | `templates/feature-development.md` | CoT + HTD | tech-stack + api-map |
| Bug fix | `templates/bug-fix.md` | CoT + MCP | project-state + tech-stack |
| Code review | `templates/code-review.md` | MCP + M-CoT | tech-stack |
| Testing | `templates/testing.md` | HTD + DTM | tech-stack |
| Refactoring | `templates/refactoring.md` | RTE + CWS | tech-stack + api-map |
| FE↔BE wiring | `templates/integration.md` | M-CoT + CWS | api-map + integration-status |
| FE feature chain | `chains/frontend-feature.md` | CoT + HTD | tech-stack |
| BE feature chain | `chains/backend-feature.md` | CoT + HTD | tech-stack + api-map |
| Fullstack wiring | `chains/fullstack-wiring.md` | M-CoT + CWS | All context |

## Decision Rules

### Rule 1: Context Loading
```
IF task is simple (< 1 file change) → load project-state only
IF task involves code → add tech-stack
IF task involves API → add api-map
IF task involves FE↔BE → add integration-status
```

### Rule 2: Technique Selection
```
IF task is sequential/procedural → CoT
IF task is complex/multi-part → HTD or RTE
IF task requires quality check → MCP
IF task spans FE + BE → M-CoT
IF context is large → CWS
IF task is novel/unfamiliar → ZCF
IF task type varies → DTM
```

### Rule 3: Parallel Safety
```
IF 2 terminals active:
  Terminal A owns: <backend-folder>/**
  Terminal B owns: <frontend-folder>/**
  Shared: KNOWLEDGE*.md, ai-agent/context/ (read-only during parallel)
  
IF same stack:
  Split by domain: auth vs training vs marketplace
  Never edit same file simultaneously
```

### Rule 4: Session Handoff
```
BEFORE ending session:
  1. Update context/project-state.md if state changed
  2. Write handoff note using orchestration/session-handoff.md
  3. Commit work-in-progress if safe
```

## BDI Loop

```
1. PERCEIVE: Read relevant context/ files
2. BELIEVE: Build mental model of current state
3. DESIRE: Clarify task goal with user
4. INTEND: Select template/chain + techniques
5. ACT: Execute plan step by step
6. VERIFY: Check against template checklist
7. UPDATE: Refresh context/ if state changed
```
