# Rules — Frontend (non-negotiable)

These are hard constraints. Breaking them is a blocking issue in `code-reviewer`.

## Components

1. **`LinkButton` always** — never `<Button asChild><Link>` (hydration error).
2. **Radix UI + Tailwind only.** No MUI / Chakra / Mantine / Ant Design.
3. **shadcn pattern** — CVA variants, `cn()` class merge, barrel export via `src/shared/components/ui/index.ts`.
4. **Tiptap content rendered through `<ContentRenderer>`** — uses dompurify. Never raw `dangerouslySetInnerHTML` on user content.

## State management

5. **Redux only for auth + preferences.** All server data through TanStack Query hooks.
6. **Never call services directly from pages.** Always through a hook.
7. **Mutations use `mutateAsync` + try/catch + toast** for inline error handling.
8. **Invalidate queries on mutation success** via `queryClient.invalidateQueries({ queryKey: […] })`.
9. **Query keys are stable + descriptive** — `['resource', params]`.

## API / Axios

10. **Never manually convert snake/camel.** Interceptor handles it.
11. **Never touch `localStorage['access_token']` directly.** Use `tokenStorage.*`.
12. **Never call `/auth/refresh-token` manually** — Axios interceptor's job.
13. **Skip auth endpoints in the 401 refresh flow.** Already handled; don't break.

## Routing

14. **Middleware is JWT-decode only** — no backend call on every nav.
15. **Indonesian slugs on member/public routes.** English on admin.
16. **`selectDashboardPath`** for role-based redirects after login.

## i18n / copy

17. **Member + public UI copy = Indonesian** via `t(...)`.
18. **Admin UI copy = English.**
19. **Add keys to BOTH `id.ts` and `en.ts`** in the same PR.
20. **Pre-launch placeholders:**
    - Prices → `a pre-launch placeholder`.
    - Landing stats → `"Segera"`.
    - **Never remove without `rules/pre-launch.md` sign-off.**

## Forms

21. **React Hook Form + Zod.** Never roll your own form state.
22. **Validation messages Indonesian** on member/public.
23. **Use `<Input>`, `<Textarea>`, `<Select>`** etc. from `ui/` — never raw HTML form elements in app code.
24. **File upload**: match backend limits (avatar 2MB / image 10MB / document 20MB / video 100MB / payment proof 5MB). Show client-side preview where sensible.

## Money + dates

25. **Rupiah** via `formatRupiah()` / `RupiahInput`. Never hand-format with `toLocaleString`.
26. **Dates** via `formatTanggal()` / `formatTanggalSingkat()`. Indonesian locale.
27. **Time zone** = Asia/Jakarta (WIB). Show "WIB" suffix on times.

## Theme / preferences

28. **Theme set via next-themes** — don't bypass.
29. **Language + theme writes** to API debounced 500 ms. Always update localStorage + Redux immediately.
30. **Don't clear theme/lang on logout** — user comfort.

## Performance

31. **Server Components by default.** `'use client'` only when needed (state/effects/browser API).
32. **`next/image`** for images in member/public UI. Never raw `<img>`.
33. **Named imports from lucide-react** — never `import * as Icons`.
34. **Check bundle size** in PRs that add deps.

## Accessibility

35. **Contrast ≥ WCAG AA.**
36. **Keyboard-navigable** with visible focus ring.
37. **Form labels + `aria-describedby`** for errors.
38. **Semantic HTML** — `<main>`, `<nav>`, `<section>`. Don't skip heading levels.
39. **`alt` text** on every image. Indonesian on public, English on admin.

## Testing

40. **Vitest + RTL for unit + component.** Playwright for e2e.
41. **Mock network via MSW**, not by mocking the Axios client.
42. **Don't test implementation details** (hook internal state, private functions).

## Tooling

43. **Before returning "done"** — `pnpm type-check && pnpm lint && pnpm format:check`.
44. **UI changes MUST be manually verified** in browser.
45. **Never `--no-verify` a hook.**
46. **Never commit `.env.local` / `.env.production`.**

## Naming

47. **camelCase** vars + functions. **PascalCase** components + types.
48. **Files** kebab-case: `admin-classes.tsx`, `use-certificates.ts`.
49. **Hook names** always start with `use…`.
50. **Barrel export** via `src/shared/components/ui/index.ts` for shared UI primitives only.
