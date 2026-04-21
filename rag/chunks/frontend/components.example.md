---
source: KNOWLEDGE-FRONTEND.md
sections: "§ Component Architecture"
last_synced: YYYY-MM-DD
tokens_estimate: 1000
related: [tech-stack]
---

# Components

All under `src/shared/components/`.

## Layout (`layout/`)

| Component | Purpose |
|-----------|---------|
| Navbar | Public top nav. Transparent on hero, solid elsewhere. Multi-tab logout via `storage` events. |
| Footer | 4-column, dark background. |
| **UnifiedSidebar** | Role-aware sidebar for all 3 dashboard layouts. 72/256 px widths. Menu config from `src/core/config/sidebar-menu.ts`. |
| DashboardHeader | Greeting + notifications + cart badge (member only) + language/theme + profile dropdown. |

## Auth (`auth/`)

Animated-bg, branding-panel, card-layout, splash-screen, legal-modal.

## Editor (`editor/`)

- `rich-text-editor.tsx` — Tiptap WYSIWYG with 17+ extensions.
- `editor-toolbar.tsx`, `document-content-editor.tsx` (PDF/DOC upload + link), `video-content-editor.tsx` (YouTube/Vimeo/Drive link + MP4 upload), `file-upload-zone.tsx`, `material-preview-modal.tsx`, `slash-command-menu.tsx`.
- Custom extensions: `font-size`, `indent`, `resizable-image`, `slash-commands`.

## Quiz (`quiz/`) — if your product has assessments

`quiz-player.tsx` → phases intro → quiz → result; `quiz-intro`, `quiz-question`, `quiz-navigation`, `quiz-result`.

## Dashboard widgets (`dashboard/`)

`stats-card.tsx`, `activity-item.tsx`, `chart-card.tsx`, `empty-state.tsx`.

## Domain components (`{{domain}}/`)

One folder per domain area, containing page-specific layout helpers: `ornament.tsx`, `stats-card.tsx`, `page-header.tsx`, `{{domain}}-status-badge.tsx`, `price-display.tsx` (+ `RupiahInput` — locale-aware currency input), `section-card.tsx`.

## Content rendering (`content/`)

`content-renderer.tsx` — read-only Tiptap HTML renderer (uses `dompurify` + `dangerouslySetInnerHTML`).

## UI primitives (`ui/`) — ~42 components

Form: `input`, `textarea`, `phone-input`, `otp-input`, `label`, `checkbox`, `radio-group`, `select`, `switch`, `slider`.
Data display: `data-table`, `table`, `badge`, `role-badge`, `status-badge`, `avatar`, `avatar-crop-dialog`, `progress`, `skeleton`.
Feedback: `alert`, `alert-dialog`, `confirm-dialog`, `sonner`.
Overlays: `dialog`, `popover`, `dropdown-menu`, `tooltip`.
Layout: `card`, `separator`, `aspect-ratio`, `accordion`, `tabs`, `carousel`.
Actions: `button` (variants), **`link-button`** (SSR-safe alternative to `<Button asChild><Link>`).
Specialised: `code-block`, `color-picker`, `icon-picker`, `mini-editor`, `captcha`.

Barrel export from `ui/index.ts`: `import { Button, Card, Dialog, Input } from '@/shared/components/ui';`

## Non-negotiable patterns

- **`LinkButton`** — always instead of `<Button asChild><Link>` (hydration error otherwise).
- **`RupiahInput`** (or local equivalent) — auto-formats with `Intl.NumberFormat('id-ID')`, stores raw number.

## Related

- `frontend/admin-pages.md` — DataTable usage patterns
- `rules/frontend.md` — LinkButton rule
