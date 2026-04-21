# Skill — Token Budget

> **Golden rule: read the smallest slice that answers the question.**

The single most important skill. Read it before every session.

## Pre-flight checklist (before any `Read`)

1. **Can a chunk answer this?** → yes → stop, read the chunk. Don't touch source files.
2. **Do I need the full file?** → If you know the symbol is around line N, use `Read(offset: N-20, limit: 60)`.
3. **Is there a smaller file?** → Entity file (30 lines) beats the full repository file (400 lines).

## Ban list

- ❌ `Read` on `KNOWLEDGE-BACKEND.md`, `KNOWLEDGE-FRONTEND.md`, `KNOWLEDGE.md` in full. These are SOURCE for `rag/chunks/` — load chunks, not source.
- ❌ Reading `go.sum`, `pnpm-lock.yaml`, `package-lock.json` unless explicitly debugging deps.
- ❌ Reading `docs/` unless the user names a specific file.
- ❌ Reading `<frontend-folder>/.next/` or `<backend-folder>/bin/` — build artefacts.

## Techniques

### 1. Grep before Read

Never `Read` blindly. `Grep` first to find exact lines.

```
Grep(pattern: "func.*Certificate", path: "<backend-folder>/internal/usecase") → file:line list
Read(file, offset: line-10, limit: 40)
```

### 2. Parallel subagent dispatch

For independent lookups (BE + FE, two entities, etc.), issue them in ONE `Task` tool call with multiple agents running in parallel. Not sequentially.

### 3. Summarize-then-reset

If working context exceeds **40K tokens**:
1. Stop.
2. Write a 500-token summary to `ai-agent/.scratchpad.md` — decisions, open questions, next step.
3. Start fresh, load only the scratchpad.

### 4. Line-ranged reads

Every `Read` call that isn't a chunk should have `offset` + `limit`. Default of 2000 lines is almost always wrong.

### 5. No speculative exploration

If you don't know which file contains `X`, **`Grep` for X**. Don't `ls` a directory and read files one by one.

### 6. Reuse prior context

If you already read a chunk in this session, don't re-read it. The harness gives you that content verbatim — use it.

## Measurement

Each agent should end its run by writing an entry to `ai-agent/.last-run.log`:

```
2026-04-21T10:22:33Z | backend-engineer | chunks_loaded=[backend/entities.md, backend/migrations.md] | tokens_est=3400 | task="add voucher entity"
```

Keep the log append-only. Every N runs, skim for patterns (always loading the same 5 chunks → add a new persona shortcut).

## Hard caps

| Scope | Max tokens loaded |
|-------|-------------------|
| Per agent run | 30 K |
| Per session | 40 K (reset after) |
| Per chunk read | 3 K (chunks are <150 lines by design) |

## Escalation

When exceeding budget, **escalate to architect** for a scoped plan before continuing — don't try to muscle through with giant reads.
