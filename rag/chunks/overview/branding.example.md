---
source: KNOWLEDGE.md
sections: "§ Branding & Contact"
last_synced: YYYY-MM-DD
tokens_estimate: 350
related: [purpose]
---

# Branding & Contact

> **Example chunk.** Fill with your organization's facts.

| Field | Value |
|-------|-------|
| Platform name | `{{PROJECT_NAME}}` |
| Company | `{{ORGANIZATION_NAME}}` |
| Location | `{{CITY, COUNTRY}}` |
| Email | `{{contact@example.com}}` |
| Phone | `{{+XX XXX XXX XXXX}}` |
| Hours | `{{Mon–Fri, 09:00–18:00 {{TIMEZONE}}}}` |
| Seed domain | `example.com` |

## Visual identity

- Logo: `/images/logo-{{ORG_SLUG}}-no-bg.png`.
- Primary colour: `{{hex / hsl}}` — defined in `tailwind.config.ts` under `colors.brand.primary`.
- Font: `{{Plus Jakarta Sans / Inter / etc.}}` — loaded via `next/font`.
- Theme: light + dark + system via `next-themes` (`attribute: "class"`).

See `ai-agent/skills/claude-design.md` for the design-token proposal.

## Language

- Default: `{{en / id / your-locale}}`.
- Secondary: `{{en}}`.
- Member-facing routes use localised slugs (e.g. `/pelatihan`, `/kelas` in Indonesian).
- Admin routes stay in English.

## Deployment domains

| Env | Frontend | Backend API |
|-----|----------|-------------|
| Prod | `app.example.com` | `api.example.com` |
| Dev (branch) | `{branch}_<frontend-folder>.example.com` | `{branch}_<backend-folder>.example.com` |
| Local | `http://localhost:5055` | `http://localhost:3010/api` |

## Related

- `rules/pre-launch.md` — public-UI placeholders
- `rules/naming.md` — copy + slug conventions
- `skills/claude-design.md` — brand-token scaffolding
