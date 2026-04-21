---
source: KNOWLEDGE-FRONTEND.md
sections: "§ (public) Route Group"
last_synced: YYYY-MM-DD
tokens_estimate: 800
related: [auth-flow, tanstack-hooks]
---

# Public Pages

Layout: `src/app/(public)/layout.tsx` — conditional: auth pages get alt layout (split-screen w/ branding panel), marketing/catalog get `<Navbar>` + `<Footer>`.

## Landing & info

| Path | Data | Description |
|------|------|-------------|
| `/` | Real API + static | Hero, stats, program showcase (Swiper), FAQ |
| `/tentang` | Mock | About: story, achievements, values, stats |
| `/kontak` | Mock | Contact form (client-side only), info, FAQ |
| `/unauthorized` | Static | 403 page |

## Auth pages

| Path | Data |
|------|------|
| `/login` | Real API (`loginThunk`) |
| `/register` | Real API (`registerThunk`) |
| `/register/verify-notice` | Static |
| `/verify-otp` | Real API |
| `/verify-email` | Real API |
| `/forgot-password` | Real API |
| `/reset-password` | Real API |
| `/auth/callback` | Real API (OAuth callback) |

## Catalog

| Path | Hooks |
|------|-------|
| `/{{catalog_slug}}` | `usePublicCategories()`, `usePublic<Domain>s()` |
| `/{{catalog_slug}}/[slug]` | `usePublic<Domain>Detail()` + related class/syllabus hooks if applicable |

## Credential verification (if applicable)

| Path | Hooks |
|------|-------|
| `/verify` | Static — manual code input |
| `/verify/[code]` | `useVerifyCertificate(code)` |

## Pre-launch placeholders

If in pre-launch mode (`rules/pre-launch.md`):
- Pricing → `a pre-launch placeholder` (Indonesian for "To be announced").
- Landing stats → `"Segera"`.
- Never remove without explicit sign-off.

## Related

- `frontend/auth-flow.md`
- `overview/status.md`
- `backend/certificates.md` — verify endpoint
