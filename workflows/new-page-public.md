# Workflow — New Public / Member Page

Owner: `frontend-engineer` (possibly with `uiux-designer` for landing pages).

## 1. Prereqs

- BE endpoints exist (public — no auth — OR member-only with `RequireAuth`).

## 2. Chunks

- `rag/chunks/frontend/public-pages.md` OR `member-pages.md` (depending on route group).
- `rag/chunks/frontend/tanstack-hooks.md`.
- `rag/chunks/overview/branding.md` for anything visual.

## 3. Route group choice

| Route | Group |
|-------|-------|
| Marketing / catalog / info | `(public)` |
| Member-authenticated content | `(dashboard)` |

Use Indonesian slugs for member/public: `/pelatihan`, `/kelas`, `/profil`, `/sertifikat`, `/modul`.

## 4. Files

| File | Purpose |
|------|---------|
| `src/core/services/*.ts` (if new domain) | service methods |
| `src/core/hooks/use-*.ts` | hooks |
| `src/app/(public|dashboard)/<route>/page.tsx` | page |
| `src/app/(public|dashboard)/<route>/layout.tsx` | only if custom layout needed |

Templates: `templates/frontend/page.tsx.tpl`, `templates/frontend/component.tsx.tpl`.

## 5. i18n (mandatory for member/public)

Add Indonesian strings to `src/core/i18n/locales/id.ts` — AND mirror English keys in `en.ts`.

Use `t('…')` everywhere. Never hard-code text.

Pre-launch reminder: pricing is **a pre-launch placeholder**. Landing stats are **"Segera"**. See `rules/pre-launch.md`.

## 6. Design polish (optional)

For hero sections / novel layouts:
- Invoke `uiux-designer` via `skills/claude-design.md`.
- Receive design tokens JSON + Tailwind delta + React draft.
- Integrate into `src/shared/components/ui/` if reusable.

## 7. SEO / metadata (public only)

```tsx
export const metadata: Metadata = {
  title: 'Halaman — {{PROJECT_NAME}}',
  description: '...',
  openGraph: { ... },
};
```

Favicon + `og:image` already configured at root.

## 8. A11y checklist

- Colour contrast ≥ WCAG AA.
- Keyboard-navigable (Tab, Enter).
- Visible focus ring (Tailwind `focus-visible:ring-*`).
- Semantic HTML (`<main>`, `<nav>`, `<section>`, `<h1>`-`<h3>`).
- `alt` text on images.
- Forms: labels + `aria-describedby` for errors.

## 9. Gates

```bash
cd <frontend-folder>
pnpm type-check
pnpm lint
pnpm dev
pnpm lighthouse       # or Lighthouse extension — target >=90 for public
```

## 10. Knowledge

`knowledge-writer` updates `public-pages.md` / `member-pages.md` + `integration-status.md`.

## 11. PR

Commit: `feat(<scope>): add <route> page`. Screenshots + Lighthouse score.

## Anti-patterns

- ❌ English copy on member/public pages.
- ❌ Raw `<img>` — use `next/image`.
- ❌ `<a href>` for internal navigation — use Next `Link` (or `LinkButton`).
- ❌ Mock data left in production code.
