# TEMPLATE — How to Reuse LONTAR

LONTAR is a **reusable methodology** for Claude-Code-driven projects — full-stack, backend-only, or data.

> Note: this repository is published under a proprietary license (see `LICENSE`). Reuse requires the Author's written permission. The instructions below apply once you have that permission.

## Where project-specific content lives

LONTAR has two tracks:

| Track                   | Purpose                                                  | Committed to public repo? |
|-------------------------|----------------------------------------------------------|---------------------------|
| `ai-agent/`             | Generic, project-agnostic template (you are here)        | ✅ yes                    |
| `ai-agent/local/`       | Your project's real chunks, agents, skills, rules        | ❌ no (gitignored)        |

**Load order — "override-then-extend":**
- Files in `ai-agent/local/<type>/` with the **same filename** as a base file **override** the base.
- Files with **new names** are **additional items** available alongside the base.
- Applies to `agents/`, `skills/`, `rules/`, `workflows/`, `rag/chunks/`.

Agents read `ai-agent/local/context.md` first for orientation, then consult `ai-agent/rag/INDEX.md` and fall through to the chunk layer (local → generic → example).

## Prerequisites

- **Claude Code** installed (https://claude.com/claude-code).
- **`rg` (ripgrep)** and **`sed`** available on your PATH (for placeholder swap).
- A target project with a **source-of-truth** markdown "knowledge" file at its root (the agent system derives RAG chunks from it).
  - Typical: `KNOWLEDGE.md`, `KNOWLEDGE-BACKEND.md`, `KNOWLEDGE-FRONTEND.md`.
  - Recommended: one per stack layer, each ≤ 5000 lines.

## Bootstrap steps

```
1. Copy the entire ai-agent/ folder into your new project's root.
   (If you started from this git repo directly, you already have it.)

2. Run find-and-replace on PLACEHOLDERS.md tokens across the folder:
      rg -l '{{ORGANIZATION_NAME}}' ai-agent/ | xargs sed -i 's/{{ORGANIZATION_NAME}}/Acme Corp/g'
      rg -l '{{PROJECT_NAME}}' ai-agent/ | xargs sed -i 's/{{PROJECT_NAME}}/Acme LMS/g'
      # ... etc for every placeholder in PLACEHOLDERS.md
   (On Windows with Git Bash / PowerShell, use equivalent tooling.)

3. Create your own source-of-truth knowledge files at the project root:
      touch KNOWLEDGE.md KNOWLEDGE-BACKEND.md KNOWLEDGE-FRONTEND.md
   Fill them with your project's overview, entity list, API routes, page
   inventory, integration status, etc. Keep section numbering consistent — the
   chunks below reference §1, §2 etc.

4. In Claude Code, invoke the `knowledge-writer` agent to chunk your
   KNOWLEDGE files into rag/chunks/:
      "Run the knowledge-writer agent to generate rag/chunks from my
       KNOWLEDGE files, mirroring the existing *.example.md structure."
   The generated <name>.md files are gitignored; only <name>.example.md
   and README.md stay in git.

5. Update ai-agent/agents/*.md frontmatter `description:` fields to reflect
   your stack if it differs from the default Go/Gin + Next.js combination
   (e.g. replace "Go/Gin/GORM" with "Node/Nest/Prisma" in
   backend-engineer.md). The BODY of each agent already references chunks,
   not stack specifics, so most agents will be reusable as-is.

6. Update ai-agent/rules/*.md to match your project conventions:
   - rules/backend.md      — your ORM/framework idioms
   - rules/frontend.md     — your UI library conventions
   - rules/naming.md       — your case-style + slug conventions
   - rules/security.md     — extend with your threat model
   - rules/pre-launch.md   — adapt or delete if post-launch already
   - rules/git.md          — your branch naming policy

7. Update ai-agent/templates/*.tpl to match your code style.
   Before editing a template:
     a. Open 2-3 REAL files of the same shape from your codebase.
     b. Mirror their conventions (imports, layout, naming).
     c. Replace the <ENTITY_NAME_PASCAL> / <domain> placeholders.

8. Update ai-agent/config.yml:
   - default_model / heavy_task_model / light_task_model
   - max_context_tokens (adjust if your context budget differs)
   - security_adjacent_paths (point at your real paths)
   - seed_domain + seed_users (for any seeder references)

9. Wire Claude Code's subagent discovery:
      mkdir -p .claude/agents
      cp ai-agent/agents/*.md .claude/agents/
   Claude Code auto-discovers subagents under .claude/agents/.

10. Remove or adapt this TEMPLATE.md as you see fit. Keep PLACEHOLDERS.md
    if you expect further template uses; otherwise delete it after step 2.
```

## Verification checklist

After bootstrapping, smoke-test the system:

1. **Router dispatch test.** Ask: *"Ask the router to plan: add an endpoint to list all invoices for a user."* → Expect a dispatch plan naming `backend-engineer` + 2-3 chunk paths + a workflow.
2. **Chunk load test.** Verify `backend-engineer` opens `rag/INDEX.md` before reading anything else — check `ai-agent/.last-run.log` if enabled.
3. **Template test.** Ask: *"Use `templates/backend/entity.go.tpl` to draft an `Invoice` entity."* → Expect a clean diff, no placeholder tokens remaining.
4. **Rule enforcement test.** Submit a deliberately rule-violating diff to `code-reviewer` (e.g. `Updates(struct{})` on GORM) → expect REQUEST_CHANGES with rule reference.
5. **i18n test.** Ask `frontend-engineer` to add a member-facing button. → Expect Indonesian copy if `skills/i18n-copy.md` is still enforced, or English if you've adapted the rule.
6. **RBAC test.** Add a new permission via `skills/rbac-change.md`. → Expect a migration pair + role_permissions sync + Redis invalidation note.
7. **Knowledge sync test.** After a merge, run `knowledge-writer`. → Expect the right chunks + `KNOWLEDGE*.md` updates.
8. **Parallel dispatch test.** Submit a fullstack feature. → Expect `fullstack-feature` to dispatch BE + FE engineers in parallel.
9. **Design test (optional).** Ask `uiux-designer` for a component. → Expect a call to `Skill({ skill: "frontend-design", ... })` + brand-aligned output.
10. **Privacy test.** Run `git status` after generating real chunks. → Expect `rag/chunks/**/*.md` to be gitignored; only `*.example.md` + `README.md` showing as staged.

## Customization points (most common edits)

| File | Why you'll edit it |
|------|---------------------|
| `rag/chunks/**/*.md` (real) | Regenerate after any KNOWLEDGE sync |
| `rules/backend.md`, `rules/frontend.md` | Stack-specific idioms |
| `rules/naming.md` | Case-style, slug language, file naming |
| `templates/backend/*.tpl`, `templates/frontend/*.tpl` | Match your actual code style |
| `agents/*/description:` frontmatter | When stack changes |
| `config.yml` | Model defaults, token caps, security paths |
| `rag/INDEX.md` | When adding a new chunk |
| `rag/glossary.md` | Project-specific vocabulary |

## Keep-as-is (rarely need editing)

These files are generic enough that most projects can leave them alone:

- `skills/token-budget.md` — universal discipline
- `skills/rag-query.md` — universal process
- `skills/commit-crafting.md` — conventional commits
- `skills/pr-description.md` — PR format
- `skills/refactor-safely.md` — generic checkpoint workflow
- `skills/test-first.md` — adjust framework sections if needed but structure is generic
- `skills/error-handling.md` — mostly stack-agnostic
- `skills/performance-audit.md` — generic profiling checklist
- `workflows/review-pr.md`, `workflows/bug-fix.md`, `workflows/release-prep.md`
- `agents/_router.md`, `agents/architect.md`, `agents/code-reviewer.md`, `agents/debugger.md` — persona shape doesn't depend on stack
- `NOTICE`, `SECURITY.md`, `CODEOWNERS` — metadata (update handles / domains only)
- `.gitignore`, `.gitattributes`

## Future evolution

If this template proves reusable across several projects, consider extracting:
- The `skills/*` + `rules/*` files into a separate npm/Go package consumed as a submodule.
- The example chunks + templates into a "new-project bootstrap" CLI.

Neither is done yet.
