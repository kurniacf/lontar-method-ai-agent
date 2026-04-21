# Skills Index

Reusable procedural skills that agents invoke. Each skill is a short playbook — NOT a persona.

## Meta / context discipline

| Skill | When to invoke |
|-------|---------------|
| [rag-query](rag-query.md) | Every task — how to pick chunks from `rag/INDEX.md` efficiently |
| [token-budget](token-budget.md) | Every task — minimum-viable-context rules |

## Design & UI

| Skill | When to invoke |
|-------|---------------|
| [claude-design](claude-design.md) | Any UI/UX / branding / visual design task. Wraps Anthropic's `canvas-design` + `frontend-design` built-in skills. |

## Code quality

| Skill | When to invoke |
|-------|---------------|
| [code-design](code-design.md) | New module/refactor; SOLID + Clean Arch check |
| [refactor-safely](refactor-safely.md) | Any non-trivial refactor |
| [test-first](test-first.md) | Writing new features (Go + TS) |
| [api-design](api-design.md) | Adding / changing an endpoint |
| [error-handling](error-handling.md) | Any code that returns errors/statuses |
| [performance-audit](performance-audit.md) | Performance regressions or pre-release audits |

## Infra / data

| Skill | When to invoke |
|-------|---------------|
| [db-migration](db-migration.md) | Every schema change |
| [rbac-change](rbac-change.md) | Adding/removing a permission |

## Collab / delivery

| Skill | When to invoke |
|-------|---------------|
| [commit-crafting](commit-crafting.md) | Before every commit |
| [pr-description](pr-description.md) | Before opening a PR |
| [i18n-copy](i18n-copy.md) | Any user-facing copy change |

## Invocation pattern

Agents include a "Skills allowed" section in their frontmatter body. Before executing, agent picks the 1-3 skills matching the task.

Skills cross-reference each other — follow links as needed. Never expand a skill into a full persona; skills are procedural, personas are role-based.
