# Prompting Techniques Reference

> Quick decision guide. For deep-dives, see `techniques/` folder.

## Technique Selection Matrix

| Technique | Acronym | Best For | When NOT to Use |
|-----------|---------|----------|-----------------|
| Chain of Thought | CoT | Sequential tasks, debugging | Parallel/independent tasks |
| Recursive Thought Expansion | RTE | Complex multi-part features | Simple single-file changes |
| Hierarchical Thought Decomposition | HTD | Architecture, multi-layer planning | Flat sequential work |
| Meta-Cognition Prompting | MCP | Quality checks, risky changes | Trivial changes |
| Multimodal Chain of Thought | M-CoT | Fullstack features, cross-layer | Single-stack tasks |
| Context Window Simulation | CWS | Large refactors, many files | Small focused tasks |
| Zero-Shot Concept Fusion | ZCF | Novel features, pattern reuse | Exact copy of existing code |
| Dynamic Task Meta-Framing | DTM | Task start, approach selection | Mid-execution (commit to plan) |

## Task Type → Technique Combo

| Task | Primary | Secondary | Template |
|------|---------|-----------|----------|
| New FE page | CoT | HTD | `templates/feature-development.md` |
| New BE endpoint | CoT | HTD | `templates/feature-development.md` |
| Fullstack feature | M-CoT | HTD + CWS | `chains/fullstack-wiring.md` |
| Bug fix | CoT | MCP | `templates/bug-fix.md` |
| Refactoring | RTE | CWS + MCP | `templates/refactoring.md` |
| FE↔BE wiring | M-CoT | CWS | `templates/integration.md` |
| Code review | MCP | M-CoT | `templates/code-review.md` |
| Testing | HTD | DTM | `templates/testing.md` |
| Novel feature | ZCF | RTE + MCP | `templates/feature-development.md` |

## Quick Reference per Technique

### CoT — Chain of Thought
**Format**: "Think step by step: 1. First... 2. Then... 3. Next..."
**the target project use**: Trace data flow from entity → repo → usecase → handler → FE service → hook → page

### RTE — Recursive Thought Expansion
**Format**: Break task into subtasks recursively until each touches ≤ 3 files
**the target project use**: Decompose "build certificate system" into DB + API + business logic + FE + integration

### HTD — Hierarchical Thought Decomposition
**Format**: L0 (Goal) → L1 (System) → L2 (Component) → L3 (File) → L4 (Code)
**the target project use**: Plan training module architecture across entity, repo, usecase, handler, route

### MCP — Meta-Cognition Prompting
**Format**: Before acting, check: Assumptions? Alternatives? Risks? Completeness? Consistency?
**the target project use**: Before adding payment gateway, verify entity has all required fields

### M-CoT — Multimodal Chain of Thought
**Format**: Reason across DATA → API → STATE → UI → FLOW simultaneously
**the target project use**: Wire /dashboard/kelas/[id] — think about entity, endpoint, React Query hook, page component, user journey all at once

### CWS — Context Window Simulation
**Format**: MUST READ → SCAN ONLY → SKIP → SUMMARIZE
**the target project use**: Refactoring auth — read authSlice fully, scan middleware, skip page components, summarize KNOWLEDGE

### ZCF — Zero-Shot Concept Fusion
**Format**: KNOWN PATTERN → NEW DOMAIN → FUSION → DIFFERENCES
**the target project use**: Build notifications by fusing ActivityLog entity pattern + RabbitMQ publisher pattern

### DTM — Dynamic Task Meta-Framing
**Format**: CLASSIFY (type/scope/risk) → SELECT approach → ADAPT if stuck
**the target project use**: "Fix deletion bug" → classify as bugfix/multi-file/medium → use CoT + MCP
