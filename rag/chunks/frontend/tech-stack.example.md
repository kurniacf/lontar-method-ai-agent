---
source: KNOWLEDGE-FRONTEND.md
sections: "§1 Tech Stack"
last_synced: YYYY-MM-DD
tokens_estimate: 600
related: [app-router, api-client]
---

# Frontend Tech Stack

> **Example chunk.** Fill with your actual versions from `package.json`.

Base: `{{FRONTEND_DIR}}/`. Package manager: `{{pnpm / yarn / npm / bun}}`.

## Core

| Package | Version |
|---------|---------|
| next | `{{^14.2.0}}` (App Router, standalone output) |
| react / react-dom | `{{^18.2.0}}` |
| typescript | `{{^5.0.0}}` |

## State & data

| Package | Role |
|---------|------|
| @reduxjs/toolkit | Global state (auth, settings) |
| @tanstack/react-query | Server state |
| axios | HTTP client (camelCase ↔ snake_case + refresh queue) |

## UI

- Radix UI primitives + Tailwind CSS + CVA + `clsx`.
- `lucide-react` icons.
- `next-themes` light / dark / system.
- `sonner` toasts.

## Rich text editor (if content authoring)

- Tiptap + `lowlight` + `tippy.js`.
- 17+ extensions: StarterKit, Heading, ResizableImage, Link, Placeholder, TextAlign, Underline, Highlight, TextStyle, Color, Superscript, Subscript, FontSize (custom), Indent (custom), CodeBlockLowlight, Table, YouTube, SlashCommands (custom).

## Forms / validation

- `react-hook-form` + `zod` + `@hookform/resolvers`.

## Charts / misc

- `recharts` (charts), `swiper` (carousel), `react-international-phone`, `react-intersection-observer`, `react-image-crop`, `dompurify`.

## Security / payments

- `@marsidev/react-turnstile` (CAPTCHA).
- Payment SDK loaded dynamically via `src/core/utils/{{gateway}}.ts` (not an npm dep).

## Dev tooling

- ESLint, Prettier (+ `prettier-plugin-tailwindcss`), Husky, lint-staged, Commitlint (conventional commits).
- Node 20.x, Next.js standalone build.

## Ports

- Dev server: **5051** internal / **5055** host via `make dev` (Docker).

## Related

- `frontend/app-router.md`
- `frontend/api-client.md`
