---
source: KNOWLEDGE.md
sections: "§ Development Status + § Integration Status"
last_synced: YYYY-MM-DD
tokens_estimate: 900
related: [purpose, frontend/integration-status]
---

# Development & Integration Status

> **Example chunk.** Populate with your project's current status (pre-launch / beta / live), and a subsystem-level matrix.

## Mode

`{{pre-launch}}` / `{{beta}}` / `{{live}}`.

If pre-launch, document which placeholders are visible to users (e.g. "pricing shown as a pre-launch placeholder" in the the target project showcase). These belong in `ai-agent/rules/pre-launch.md`.

## Subsystems status matrix

| Subsystem | Status |
|-----------|--------|
| Auth (login / register / OAuth / OTP / reset) | ✅ Fully integrated |
| User management (CRUD / bulk / export) | ✅ Fully integrated |
| Role & permission management | ✅ Fully integrated |
| Profile & preferences | ✅ Fully integrated |
| {{DOMAIN_SUBSYSTEM_1}} | ✅ / 🚧 / ❌ |
| {{DOMAIN_SUBSYSTEM_2}} | ✅ / 🚧 / ❌ |
| Payment gateway (if applicable) | ✅ / 🚧 / ❌ |
| Admin dashboard stats | ✅ Fully integrated |
| Audit log | ✅ / 🚧 / ❌ |

Legend:

- ✅ Fully integrated — FE + BE wired end-to-end.
- 🚧 In progress — one side exists, the other is stubbed.
- ❌ Not built yet — placeholder / design pending.

## Not built yet

| Feature | Notes |
|---------|-------|
| {{FEATURE}} | {{why it's parked — waiting on design / BE / product / etc.}} |

## What this chunk should contain (real version)

When `knowledge-writer` regenerates:

- Current mode + any launch-gated placeholders.
- Subsystem → status table (one row per coherent domain area).
- "Not built yet" table with reasons.
- A handful of "last-changed highlights" if the team wants short history.

Keep it scannable — readers use this to decide where to invest next.

## Related

- `frontend/integration-status.md` — page-by-page wiring detail
- `backend/handlers-routes.md` — authoritative endpoint list
