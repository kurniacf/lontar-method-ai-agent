---
source: KNOWLEDGE.md
sections: "§1 Project Overview"
last_synced: YYYY-MM-DD
tokens_estimate: 400
related: [roles, status, branding]
---

# Purpose & Target Users

> **Example chunk.** Replace the placeholders below with facts from your own `KNOWLEDGE.md`. Keep this chunk ≤ ~150 lines.

**{{PROJECT_NAME}}** is a {{one-line-elevator-pitch — what the product is}}.

## Domain / problem space

Briefly describe the domain. For an LMS this was ISO certifications; for a fintech it might be a payment/lending flow; for an internal tool it's the business process.

| Area / concept | Focus |
|----------------|-------|
| {{AREA_1}} | {{what this covers}} |
| {{AREA_2}} | {{…}} |

## Target users

- Primary audience: {{e.g. IT professionals seeking ISO 27001 cert}}
- Secondary: {{e.g. enterprise admins, auditors}}
- Roles in the system: {{superadmin, admin, instructor, member}} — see `overview/roles.md`.

## Deployment model

- Monorepo / polyrepo layout: {{monorepo with <frontend-folder> + <backend-folder>}}
- Dev ports: FE {{5055}} / BE {{3010}} on host; {{5051}} / {{3000}} internally.
- Prod: `app.example.com` (frontend) + `api.example.com` (API).

## What this chunk should contain (real version)

When `knowledge-writer` fills this in from your project's KNOWLEDGE:

- One-line purpose statement.
- A domain table (2-5 rows of concept → focus).
- Target-user list.
- Deployment topology + dev vs prod URL map.

Keep it scannable. Do not duplicate facts that live in other chunks — cross-link instead.

## Related

- `overview/roles.md` — RBAC roles + hierarchy
- `overview/status.md` — lifecycle stage, integration status
- `overview/branding.md` — company + visual identity
