# 🌿 LONTAR

> **L**ayered **O**rchestration of **N**arrow-context **T**emplated **A**gents & **R**AG
>
> An Indonesian palm-leaf philosophy for Claude Code — small chunks, expert personas, zero waste.

[![License](https://img.shields.io/badge/license-Proprietary-red.svg)](./LICENSE)
[![Author](https://img.shields.io/badge/author-Kurnia_Cahya_Febryanto-blue)](https://kurniacf.com)
[![Claude Code](https://img.shields.io/badge/for-Claude_Code-8B5CF6)](https://claude.com/claude-code)
[![Status](https://img.shields.io/badge/status-research_%26_development-orange)](#)

**LONTAR** is a reusable AI-agent methodology for Claude Code. It is designed for researchers, indie developers, and teams who want accurate, fast, and token-efficient agent workflows across many projects and many stacks. Drop it into any project, fill the `local/` overlay with your project's specifics, and start shipping.

---

> **Token budget philosophy — read the smallest slice that answers the question.**

## Why the name?

**Lontar** are palm-leaf manuscripts from Bali and Java, used for centuries to store knowledge in small inscribed fragments. LONTAR mirrors that: knowledge is **chunked**, personas are **specialists**, context is **minimal**.

## What does it do?

LONTAR is a methodology for multi-persona AI agent workflows against any full-stack, backend, or data project. Out of the box you get:

- 10+ role-specific personas (architect, backend-engineer, frontend-engineer, code-reviewer, …)
- A pseudo-RAG system with a chunk index + per-domain chunks (override-then-extend via `local/`)
- 15+ procedural skills (token discipline, RAG query, claude-design wrapper, TDD, commit crafting, …)
- Multi-step workflows for features, bug-fixes, schema changes, PR reviews, and releases
- Code-skeleton templates aligned with project conventions
- Hard rules files (backend, frontend, naming, security, git, …)
- A dual-track layout separating generic template from private project overlay

## Author & License

Created by **Kurnia Cahya Febryanto** ([kurniacf.com](https://kurniacf.com)).

This repository is published under a proprietary license — see [LICENSE](./LICENSE).
Source is visible for reference; reuse requires written permission.
Architectural ideas and patterns are free to be independently re-implemented.

To switch to MIT or Apache-2.0 in the future, replace the contents of `LICENSE`
with the SPDX-standard license text and keep the copyright line
`Copyright (c) 2026 Kurnia Cahya Febryanto`.

## Reusing as a Template

If you have permission to reuse this system, see [TEMPLATE.md](./TEMPLATE.md)
for step-by-step instructions and [PLACEHOLDERS.md](./PLACEHOLDERS.md) for the
token dictionary.

## Sanitization & Privacy

The **real** RAG chunks under `rag/chunks/**/*.md` contain project-specific
facts (entities, routes, env vars) and are **gitignored**. Only the generic
`*.example.md` companions are committed. When you bootstrap this template for
a new project, generate your own `*.md` chunks locally via the
`knowledge-writer` agent — they stay on your disk and never leave.

No secrets, tokens, client names, or paying-customer references are committed.
See [rag/chunks/README.md](./rag/chunks/README.md) for details.

## How it works (one-page tour)

```
                ┌──────────────┐
  User  ─────► │   _router    │  reads user intent + rag/INDEX.md
                │  (meta-agent)│  → picks persona(s) + chunks + workflow
                └──────┬───────┘
                       │
     ┌─────────────────┼────────────────────────┐
     │                 │                        │
┌────▼─────┐   ┌───────▼──────┐     ┌──────────▼────────┐
│ persona  │   │  rag/INDEX   │     │  workflows/*.md    │
│ (agent)  │   │  → 1-3 chunks│     │  (numbered steps)  │
└────┬─────┘   └──────┬───────┘     └──────────┬────────┘
     │                │                         │
     │                ▼                         │
     │       ┌────────────────┐                 │
     │       │ rag/chunks/**  │ ← source-derived│
     │       │ (~150 lines ea) │                 │
     │       └────────────────┘                 │
     │                                          │
     ▼                                          ▼
┌────────────┐                       ┌────────────────┐
│ skills/*   │  procedural playbooks │ templates/**   │  code skeletons
│ (e.g. TDD) │                       │ (match real code)│
└────────────┘                       └────────────────┘
     │
     ▼
┌─────────────┐
│ rules/*.md  │  non-negotiable constraints (backend, frontend, security, …)
└─────────────┘
```

## Directory layout

```
ai-agent/
├── README.md            ← you are here
├── MANIFEST.md          ← machine-readable index of everything
├── config.yml           ← defaults (models, token caps, paralleism)
│
├── agents/              ← persona definitions (YAML + Markdown)
│   ├── _router.md       ← meta-agent; route task to persona(s)
│   ├── architect.md
│   ├── backend-engineer.md
│   ├── frontend-engineer.md
│   ├── fullstack-feature.md
│   ├── uiux-designer.md
│   ├── test-engineer.md
│   ├── devops-engineer.md
│   ├── code-reviewer.md
│   ├── debugger.md
│   └── knowledge-writer.md
│
├── skills/              ← reusable procedural skills
│   ├── _index.md
│   ├── claude-design.md       ← wraps Anthropic canvas-design + frontend-design
│   ├── rag-query.md
│   ├── token-budget.md
│   ├── code-design.md
│   ├── commit-crafting.md
│   ├── pr-description.md
│   ├── refactor-safely.md
│   ├── test-first.md
│   ├── api-design.md
│   ├── db-migration.md
│   ├── rbac-change.md
│   ├── i18n-copy.md
│   ├── error-handling.md
│   └── performance-audit.md
│
├── rag/                 ← pseudo-RAG over KNOWLEDGE*.md
│   ├── INDEX.md         ← topic → chunk routing (start here every task)
│   ├── glossary.md      ← project-specific terms
│   ├── QUERIES.md       ← worked examples
│   └── chunks/
│       ├── overview/    (purpose, roles, status, branding)
│       ├── backend/     (15 chunks — entities, routes, auth, midtrans, …)
│       └── frontend/    (14 chunks — router, hooks, pages, …)
│
├── workflows/           ← multi-step playbooks
│   ├── new-feature.md
│   ├── bug-fix.md
│   ├── schema-change.md
│   ├── new-page-admin.md
│   ├── new-page-public.md
│   ├── review-pr.md
│   └── release-prep.md
│
├── templates/           ← code skeletons (adapt to your code style)
│   ├── backend/         (entity, repo, usecase, handler, route, migrations, seeder)
│   └── frontend/        (page, admin-page, component, hooks, slice, zod schema)
│
└── rules/               ← non-negotiable constraints
    ├── backend.md
    ├── frontend.md
    ├── naming.md
    ├── security.md
    ├── pre-launch.md    ← a pre-launch placeholder + launch posture
    └── git.md
```

Also wired:

- `.claude/agents/*.md` — copies of every persona so Claude Code's native subagent dispatcher auto-discovers them.

And **legacy** (preserved for reference):

- `AGENT-CONFIG.md` — old BDI-framework configuration doc.
- `context/`, `orchestration/`, `prompts/`, `scripts/`, `techniques/` — BDI toolkit from an earlier iteration. Still useful for advanced prompting techniques (CoT, RTE, HTD, MCP, M-CoT, CWS, ZCF, DTM).

## Typical request walk-through

```
User:  "Add an endpoint to list certificates for a class."

1. _router reads rag/INDEX.md keyword shortcuts.
2. Picks persona: backend-engineer.
3. Dispatch plan:
   - chunks: backend/handlers-routes.md, backend/certificates.md, backend/entities.md
   - workflow: new-feature.md (BE-only slice)
   - templates: backend/handler.go.tpl, backend/route.go.tpl
   - skills: api-design, error-handling, commit-crafting
4. backend-engineer executes:
   - repo method, usecase method, handler, route
   - go build / go vet / go test / make swagger
5. code-reviewer (Opus) reviews.
6. knowledge-writer patches rag/chunks/backend/handlers-routes.md.
7. Commit: feat(certificate): add class-scoped list endpoint.
```

## How to use

**From Claude Code:** any persona in `.claude/agents/` is auto-discovered. Start a task with a specific persona via the `Task` tool, or let the built-in orchestrator pick via the description fields.

Example invocations:

- *"Ask the backend-engineer agent to add a Voucher entity with code, discount, expiry."*
- *"Have the uiux-designer design a premium admin-certificates hero."*
- *"Dispatch the code-reviewer to red-team the diff on this PR."*
- *"Run the knowledge-writer to sync chunks after the last merge."*

**From a shell / scripts:** read `MANIFEST.md` for machine-readable entries.

## Token budget targets

| Task | Before this system | After this system | Savings |
|------|--------------------|-------------------|---------|
| "Add a new entity" | ~38K tokens (full `KNOWLEDGE-BACKEND.md`) | ~4K tokens (3 chunks) | ~90% |
| "Wire a new admin page" | ~31K tokens (full `KNOWLEDGE-FRONTEND.md`) | ~3.5K tokens (3 chunks) | ~88% |
| "Review a PR" | ~70K tokens (both KNOWLEDGE files) | ~6K tokens (rules + 2 chunks + diff) | ~90% |

Details in `skills/token-budget.md`.

## Keeping it fresh

- `knowledge-writer` agent runs after every non-trivial merge.
- `KNOWLEDGE*.md` files at repo root remain the source of truth; chunks are derived.
- If a chunk drifts from reality, fix the chunk AND the source.

## Related

- `MANIFEST.md` — full contents index
- `rag/INDEX.md` — topic → chunk routing
- `rag/QUERIES.md` — worked examples
- `agents/_router.md` — meta-agent that dispatches
- `config.yml` — defaults
