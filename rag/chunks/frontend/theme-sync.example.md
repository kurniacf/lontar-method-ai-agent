---
source: KNOWLEDGE-FRONTEND.md
sections: "§ Theme & Preferences"
last_synced: YYYY-MM-DD
tokens_estimate: 500
related: [redux-slices, api-client]
---

# Theme & Preferences Sync

## 4-source sync pipeline

```
API (GET /profile/preferences)
  → fetchPreferencesThunk
  → Redux settingsSlice (theme, language, emailNotifications)
  → localStorage ('settings_theme', 'settings_language', 'settings_email_notifications')
  → next-themes (localStorage['theme'] for ThemeProvider)
```

## Theme

- Provider: next-themes `<ThemeProvider attribute="class" defaultTheme="system">`.
- Modes: `light` / `dark` / `system`.
- Tailwind: `darkMode: 'class'` in `tailwind.config.ts`.
- CSS variables (HSL) in `globals.css` for both light and dark palettes.
- Switcher: `theme-switcher.tsx` — Sun/Moon/Monitor icons.
- Save: debounced 500 ms via `userService.updatePreferences({ theme })`.

## Language

- Supported: `en`, `id`. Default `{{id}}`.
- Storage: Redux → localStorage (`settings_language`).
- Axios request interceptor attaches `Accept-Language` header.
- Hook: `useTranslations()` → `{ t: (key) => string, language }`.
- Type-safe: `NestedKeyOf` utility enables dot-notation keys (`t('auth.loginTitle')`).
- Switcher: `language-switcher.tsx`.

## Translation key groups

- `common.*` — save, cancel, delete, edit, view, search, loading.
- `brand.*` — app name, company name, tagline, copyright.
- `nav.*` — home, domain-entity, dashboard, login, logout.
- `auth.*` — login/register/forgot/verification screens.
- `validation.*` — form validation messages.

## Edge cases

- New user with no preferences → API returns defaults (`theme: "system"`, `language: "en"`).
- Network error on save → UI already updated (localStorage + Redux), warning logged, no rollback.
- Multi-tab → changes don't cross-tab; syncs on next page load.
- Unauthenticated → localStorage only.
- Logout → keeps theme/lang in localStorage for user comfort.

## Related

- `frontend/redux-slices.md` — settingsSlice details
- `frontend/api-client.md` — Accept-Language header
