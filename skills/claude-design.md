# Skill — Claude Design (wraps Anthropic's built-in design skills)

> **This skill wraps Anthropic's built-in `canvas-design` and `frontend-design` skills.**

## When to invoke

Any task that touches visual design:

- New UI component for your project (shadcn/ui spec).
- Landing-page hero section or promotional banner.
- Brand-aligned graphic (poster, social image, illustration).
- Design tokens extension (colours, spacing, typography).
- Figma → code flow (the user shares a Figma URL or screenshot).
- A11y annotations / contrast review.

## Anthropic built-ins

| Built-in skill | Path | Purpose |
|---|---|---|
| `canvas-design` | `/mnt/skills/examples/canvas-design/SKILL.md` | SVG/PNG static visuals, posters, banners, mockups |
| `frontend-design` | `/mnt/skills/public/frontend-design/SKILL.md` | React + Tailwind component code, polished UI |

Invoke via `Skill` tool, e.g.:

- `Skill({ skill: "frontend-design", args: "Admin class card with status badge" })`
- `Skill({ skill: "canvas-design", args: "A4 certificate mockup with QR in bottom-right" })`

The top-level `uiux-designer` persona orchestrates both.

## Brand tokens (example)

Canonical tokens (until a formal design system exists — **TODO: verify with KurniaCF**):

```ts
// tailwind.config.ts extension proposal
{
  colors: {
    brand: {
      primary:   'hsl(217, 91%, 55%)',   // blue — main CTA & accents (TODO confirm)
      secondary: 'hsl(186, 72%, 45%)',   // teal — complementary
      accent:    'hsl(32, 95%, 55%)',    // amber — warnings / highlights
      success:   'hsl(142, 72%, 42%)',
      error:     'hsl(0, 78%, 56%)',
      info:      'hsl(200, 84%, 52%)',
    },
  },
  fontFamily: {
    sans: ['Plus Jakarta Sans', 'ui-sans-serif', 'system-ui'],
  },
  spacing: { // 4pt scale, already default Tailwind; reinforce
    '18': '4.5rem', '22': '5.5rem', '30': '7.5rem',
  },
  borderRadius: { 'xl': '1rem', '2xl': '1.25rem' },
}
```

Logo: `/images/logo-{{ORG_SLUG}}-no-bg.png`. Layout: Tailwind + Radix primitives; never introduce a new UI lib without architect sign-off.

## Output contract

For any design request, produce **all three**:

1. **Design tokens (JSON)** — any new colour/spacing/typography added.
2. **Tailwind config delta** — the minimal merge into `tailwind.config.ts`.
3. **A shadcn/ui-style `.tsx` component** using:
   - Radix primitive (where applicable).
   - CVA for variants.
   - `cn()` helper (`src/core/utils/cn.ts`).
   - Barrel-exported via `src/shared/components/ui/index.ts`.

For static visual assets (poster/banner/mockup):

1. SVG or PNG file path.
2. A written description of the composition.
3. If it's a component mock, the Tailwind/CVA translation too.

## Conventions to enforce

- Radix UI primitives only (no Mantine / MUI / Chakra).
- `LinkButton` instead of `<Button asChild><Link>`.
- Indonesian copy for member/public UI (`src/core/i18n/locales/id.ts`).
- `formatRupiah()` for prices; show **a pre-launch placeholder** for pre-launch prices.
- Dark-mode-ready: all colours via CSS variables in `globals.css`, not hard-coded.

## A11y checklist (non-negotiable)

- Colour contrast ≥ WCAG AA (4.5:1 for body text, 3:1 for large text + non-text).
- All interactive elements keyboard-focusable with visible focus ring.
- Form inputs have associated `<Label>` + `aria-describedby` for error text.
- Images have meaningful `alt` text (Indonesian on public, English on admin).
- Use semantic headings (no jumping levels).

## Related

- `skills/i18n-copy.md` — copy conventions.
- `rag/chunks/frontend/components.md` — existing components to reuse.
- `rag/chunks/overview/branding.md` — brand values.
