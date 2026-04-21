# RAG Chunks

This folder holds the retrieval-augmented knowledge the agent system reads.

## Two kinds of files

| Suffix | Committed? | Purpose |
|--------|------------|---------|
| `*.example.md` | **Yes** (public) | Generic, de-identified templates showing what shape of content belongs in each chunk |
| `*.md` (no `.example`) | **No** (gitignored) | Project-specific chunks generated locally from your own `KNOWLEDGE*.md` files |

The `.gitignore` at the repo root enforces this:

```
rag/chunks/**/*.md
!rag/chunks/**/*.example.md
!rag/chunks/**/README.md
```

## Why `.example.md` only?

Real chunks contain concrete business facts — entity names, routes, env vars, payment-gateway wiring, role hierarchies, per-page integration status, etc. Those facts are private to each consuming project.

Publishing the **shape** (what fields, what section structure, what cross-links) lets readers understand the system without seeing any specific project's details.

## How to generate real chunks locally

After cloning this template into your own project:

1. Create your own `KNOWLEDGE.md`, `KNOWLEDGE-BACKEND.md`, `KNOWLEDGE-FRONTEND.md` at the root of the target project.
2. From Claude Code, invoke the `knowledge-writer` agent:
   > "Run the knowledge-writer agent to chunk my KNOWLEDGE files into `ai-agent/rag/chunks/`."
3. The agent will emit one `<topic>.md` per example file, mirroring the `.example.md` structure but filled with your project's facts.
4. Because the real `.md` files are gitignored, they stay local. Your public repo only shows the examples.

## Folder layout

```
rag/chunks/
├── README.md                 ← you are here
├── overview/
│   ├── *.example.md          (committed)
│   └── *.md                  (gitignored — generated locally)
├── backend/
│   ├── *.example.md          (committed)
│   └── *.md                  (gitignored)
└── frontend/
    ├── *.example.md          (committed)
    └── *.md                  (gitignored)
```

## Example vs real — conventions

- `.example.md` files:
  - Use `{{PLACEHOLDER}}` tokens from `ai-agent/PLACEHOLDERS.md`.
  - Describe *what kind of content* belongs here, with minimal real examples.
  - Stay ≤ ~150 lines — same cap as real chunks.
  - Include the same YAML frontmatter structure (`source`, `sections`, `last_synced`, `tokens_estimate`, `related`).
- Real `.md` files:
  - Mirror the example's structure, filled with your project's actual facts.
  - Stay source-of-truth-aligned by running `knowledge-writer` after every merge that changes the KNOWLEDGE files.

## Related

- `ai-agent/rag/INDEX.md` — topic → chunk routing
- `ai-agent/agents/knowledge-writer.md` — the sync agent
- `ai-agent/TEMPLATE.md` — how to bootstrap a new project
- `ai-agent/PLACEHOLDERS.md` — placeholder dictionary
