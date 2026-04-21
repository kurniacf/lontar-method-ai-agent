# LONTAR — Manifest

> LONTAR is a methodology for multi-persona AI agent workflows against any full-stack, backend, or data project. It is designed for researchers, indie developers, and teams who want accurate, fast, and token-efficient agent workflows in Claude Code across many projects and many stacks.

Machine-readable index. Updated whenever an entry is added/removed.

Last updated: 2026-04-21.

## Agents

| Path | Role | Model | Tokens (est) | Updated |
|------|------|-------|--------------|---------|
| agents/_router.md | Meta-agent — routes tasks to personas | sonnet | 1400 | 2026-04-21 |
| agents/architect.md | Cross-stack design, ADRs | opus | 1300 | 2026-04-21 |
| agents/backend-engineer.md | <backend-folder>/ Go work | sonnet | 1500 | 2026-04-21 |
| agents/frontend-engineer.md | <frontend-folder>/ Next.js work | sonnet | 1600 | 2026-04-21 |
| agents/fullstack-feature.md | End-to-end feature orchestrator | sonnet | 1400 | 2026-04-21 |
| agents/uiux-designer.md | Design — wraps canvas-design + frontend-design | sonnet | 1500 | 2026-04-21 |
| agents/test-engineer.md | Unit + integration + e2e tests | sonnet | 1500 | 2026-04-21 |
| agents/devops-engineer.md | Docker, CI, deploy, env | sonnet | 1300 | 2026-04-21 |
| agents/code-reviewer.md | PR review + red-team | opus | 1600 | 2026-04-21 |
| agents/debugger.md | Incident diagnosis | sonnet | 1400 | 2026-04-21 |
| agents/knowledge-writer.md | Sync KNOWLEDGE + chunks | sonnet | 1400 | 2026-04-21 |

## Skills

| Path | Purpose | Tokens (est) | Updated |
|------|---------|--------------|---------|
| skills/_index.md | Skill router | 350 | 2026-04-21 |
| skills/rag-query.md | How to pick chunks | 500 | 2026-04-21 |
| skills/token-budget.md | Minimum-viable context discipline | 650 | 2026-04-21 |
| skills/claude-design.md | Wraps canvas-design + frontend-design | 900 | 2026-04-21 |
| skills/code-design.md | SOLID + Go/TS idioms | 700 | 2026-04-21 |
| skills/commit-crafting.md | Conventional commits | 500 | 2026-04-21 |
| skills/pr-description.md | PR body template | 450 | 2026-04-21 |
| skills/refactor-safely.md | Safe refactor checkpoints | 500 | 2026-04-21 |
| skills/test-first.md | TDD adapted | 650 | 2026-04-21 |
| skills/api-design.md | REST conventions | 700 | 2026-04-21 |
| skills/db-migration.md | golang-migrate workflow | 850 | 2026-04-21 |
| skills/rbac-change.md | Permission add/remove | 700 | 2026-04-21 |
| skills/i18n-copy.md | Indonesian copy conventions | 600 | 2026-04-21 |
| skills/error-handling.md | Standardised error shape (BE + FE) | 600 | 2026-04-21 |
| skills/performance-audit.md | Perf checklist | 650 | 2026-04-21 |

## RAG — meta files

| Path | Purpose | Tokens (est) | Updated |
|------|---------|--------------|---------|
| rag/INDEX.md | Topic → chunk routing | 1100 | 2026-04-21 |
| rag/glossary.md | Project-specific terms | 650 | 2026-04-21 |
| rag/QUERIES.md | Worked examples | 1100 | 2026-04-21 |

## RAG — chunks

### overview/ (4)

| Path | Source | Tokens (est) |
|------|--------|--------------|
| rag/chunks/overview/purpose.md | KNOWLEDGE.md §1 | 400 |
| rag/chunks/overview/roles.md | KNOWLEDGE.md §4 | 600 |
| rag/chunks/overview/status.md | KNOWLEDGE.md §1 + §11 | 900 |
| rag/chunks/overview/branding.md | KNOWLEDGE.md §1 | 350 |

### backend/ (15)

| Path | Source | Tokens (est) |
|------|--------|--------------|
| rag/chunks/backend/tech-stack.md | KNOWLEDGE-BACKEND.md §1 | 400 |
| rag/chunks/backend/architecture.md | KNOWLEDGE-BACKEND.md §3-§4 | 1200 |
| rag/chunks/backend/entities.md | KNOWLEDGE-BACKEND.md §5 | 2400 |
| rag/chunks/backend/repositories.md | KNOWLEDGE-BACKEND.md §6 | 1400 |
| rag/chunks/backend/usecases.md | KNOWLEDGE-BACKEND.md §7 | 1600 |
| rag/chunks/backend/handlers-routes.md | KNOWLEDGE-BACKEND.md §8+§10 | 2400 |
| rag/chunks/backend/auth-rbac.md | KNOWLEDGE-BACKEND.md §9 | 1000 |
| rag/chunks/backend/migrations.md | KNOWLEDGE-BACKEND.md §11 | 1100 |
| rag/chunks/backend/seeders.md | KNOWLEDGE-BACKEND.md §12 | 700 |
| rag/chunks/backend/minio.md | extracted | 600 |
| rag/chunks/backend/redis.md | extracted | 500 |
| rag/chunks/backend/rabbitmq.md | extracted | 450 |
| rag/chunks/backend/midtrans.md | extracted | 750 |
| rag/chunks/backend/certificates.md | extracted | 900 |
| rag/chunks/backend/env-vars.md | KNOWLEDGE-BACKEND.md §13 | 900 |

### frontend/ (14)

| Path | Source | Tokens (est) |
|------|--------|--------------|
| rag/chunks/frontend/tech-stack.md | KNOWLEDGE-FRONTEND.md §1 | 600 |
| rag/chunks/frontend/app-router.md | KNOWLEDGE-FRONTEND.md §3 | 800 |
| rag/chunks/frontend/route-groups.md | KNOWLEDGE-FRONTEND.md §3 | 700 |
| rag/chunks/frontend/components.md | KNOWLEDGE-FRONTEND.md §4 | 1000 |
| rag/chunks/frontend/redux-slices.md | KNOWLEDGE-FRONTEND.md §5 | 900 |
| rag/chunks/frontend/tanstack-hooks.md | KNOWLEDGE-FRONTEND.md §5-§6 | 1200 |
| rag/chunks/frontend/api-client.md | KNOWLEDGE-FRONTEND.md §6 | 1100 |
| rag/chunks/frontend/auth-flow.md | KNOWLEDGE-FRONTEND.md §7 | 750 |
| rag/chunks/frontend/theme-sync.md | KNOWLEDGE-FRONTEND.md §8 | 500 |
| rag/chunks/frontend/admin-pages.md | KNOWLEDGE-FRONTEND.md §3 (admin) | 1100 |
| rag/chunks/frontend/member-pages.md | KNOWLEDGE-FRONTEND.md §3 (dashboard) | 900 |
| rag/chunks/frontend/instructor-pages.md | KNOWLEDGE-FRONTEND.md §3 (instructor) | 450 |
| rag/chunks/frontend/public-pages.md | KNOWLEDGE-FRONTEND.md §3 (public) | 800 |
| rag/chunks/frontend/integration-status.md | KNOWLEDGE-FRONTEND.md §10 | 800 |

## Workflows

| Path | Purpose | Tokens (est) | Updated |
|------|---------|--------------|---------|
| workflows/new-feature.md | End-to-end feature | 1200 | 2026-04-21 |
| workflows/bug-fix.md | Reproduce → bisect → fix | 600 | 2026-04-21 |
| workflows/schema-change.md | Migration + types | 700 | 2026-04-21 |
| workflows/new-page-admin.md | Wire a new admin page | 550 | 2026-04-21 |
| workflows/new-page-public.md | New member/public page | 600 | 2026-04-21 |
| workflows/review-pr.md | PR review flow | 700 | 2026-04-21 |
| workflows/release-prep.md | Pre-deploy checklist | 900 | 2026-04-21 |

## Templates

### backend/ (8)

| Path | Purpose |
|------|---------|
| templates/backend/entity.go.tpl | Entity struct + methods |
| templates/backend/repository.go.tpl | Repo with BaseRepo patterns |
| templates/backend/usecase.go.tpl | UseCase + DTO mapping |
| templates/backend/handler.go.tpl | HTTP handler + Swagger annotations |
| templates/backend/route.go.tpl | Route registration snippet |
| templates/backend/migration_up.sql.tpl | Idempotent UP |
| templates/backend/migration_down.sql.tpl | Inverse DOWN |
| templates/backend/seeder.go.tpl | Idempotent seeder |

### frontend/ (7)

| Path | Purpose |
|------|---------|
| templates/frontend/page.tsx.tpl | Member/public page |
| templates/frontend/admin-page.tsx.tpl | Admin list page with DataTable |
| templates/frontend/component.tsx.tpl | shadcn-style component (CVA) |
| templates/frontend/hook-query.ts.tpl | TanStack read hooks |
| templates/frontend/hook-mutation.ts.tpl | TanStack mutations |
| templates/frontend/redux-slice.ts.tpl | Redux Toolkit slice |
| templates/frontend/schema-zod.ts.tpl | Zod schemas + types |

## Rules

| Path | Purpose | Tokens (est) |
|------|---------|--------------|
| rules/backend.md | 44 hard constraints (Go/GORM/API/security/…) | 900 |
| rules/frontend.md | 50 hard constraints (Next/Redux/Axios/…) | 900 |
| rules/naming.md | Naming conventions (snake/camel/kebab/Pascal) | 550 |
| rules/security.md | 44 security rules + red-team checklist | 1100 |
| rules/pre-launch.md | a pre-launch placeholder + launch posture | 500 |
| rules/git.md | Branch / commit / PR / hook rules | 550 |

## Top-level

| Path | Purpose |
|------|---------|
| README.md | Entry-point overview |
| MANIFEST.md | This file |
| config.yml | Defaults — models, token caps, etc. |

## Legacy (preserved, not in primary flow)

| Path | Purpose |
|------|---------|
| AGENT-CONFIG.md | Legacy BDI-framework config |
| context/ | Legacy compressed-state files |
| orchestration/ | Multi-session coordination guides |
| prompts/ | Legacy prompt templates + chains |
| scripts/ | Bash helpers (generate-context, token-estimate, check-integration) |
| techniques/ | 8 prompting-technique deep-dives (CoT/RTE/HTD/MCP/M-CoT/CWS/ZCF/DTM) |

## Repository Metadata

| File                | Purpose                                      |
|---------------------|----------------------------------------------|
| LICENSE             | Proprietary license, © Kurnia Cahya Febryanto|
| NOTICE              | Authorship + trademark notices               |
| README.md           | Entry point                                  |
| TEMPLATE.md         | How to reuse for new projects                |
| PLACEHOLDERS.md     | Placeholder token dictionary                 |
| SECURITY.md         | Security reporting policy                    |
| CODEOWNERS          | GitHub code ownership                        |
| .gitignore          | Git exclusions                               |
| .gitattributes      | Line-ending & text normalization             |
| rag/chunks/README.md | Explains the .example.md-only policy         |

## Claude Code wiring

| Path | Contains |
|------|----------|
| .claude/agents/*.md | One copy per agent for Claude Code auto-discovery |

## File count summary

- agents: 11
- skills: 15 (incl. _index)
- rag meta: 3 (INDEX, glossary, QUERIES)
- rag chunks: 33 (4 overview + 15 backend + 14 frontend)
- workflows: 7
- templates: 15 (8 BE + 7 FE)
- rules: 6
- top-level meta: 3 (README, MANIFEST, config.yml)
- .claude/agents copies: 11

**Total new files: ~104**
