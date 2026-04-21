---
source: KNOWLEDGE-FRONTEND.md
sections: "§ State Management — Redux"
last_synced: YYYY-MM-DD
tokens_estimate: 900
related: [api-client, auth-flow, theme-sync]
---

# Redux Store

> **Example chunk.** Keep Redux SMALL — only for auth + preferences. Server data belongs in React Query.

`src/store/index.ts` + `src/store/slices/*.ts`. Typed hooks: `useAppDispatch()`, `useAppSelector()`.

## Reducers

```
{ auth: authSlice, settings: settingsSlice }
```

## Auth slice (`authSlice.ts`)

### State

```ts
{
  user: UserProfile | null
  accessToken: string | null
  refreshToken: string | null
  isAuthenticated: boolean
  isInitialized: boolean       // gates <SplashScreen>
  isLoading: boolean
  error: string | null
}
```

### Thunks (6)

| Thunk | Calls | Purpose |
|-------|-------|---------|
| `loginThunk` | authService.login() | Sets user + tokens + isAuthenticated |
| `registerThunk` | authService.register() | Clears error |
| `logoutThunk` | authService.logout() | Always clears state |
| `refreshTokenThunk` | authService.refreshToken() | Updates tokens |
| `fetchProfileThunk` | authService.getProfile() | Sets user + isAuthenticated |
| `initializeAuthThunk` | authService.getProfileDirect() | Boot: check tokens → fetch profile → handle offline (`OFFLINE_INIT`) |

### Selectors

`selectUser`, `selectRole`, `selectIsAuthenticated`, `selectIsInitialized`, `selectIsLoading`, `selectAuthError`, `selectHasRole(name)`, `selectHasPermission(name)`, `selectHasMinHierarchy(level)`, `selectDashboardPath` (role-based route).

## Settings slice (`settingsSlice.ts`)

### State

```ts
{
  language: 'en' | 'id'
  theme: 'light' | 'dark' | 'system'
  emailNotifications: boolean
  sidebarCollapsed: boolean
  preferencesLoaded: boolean
}
```

### Thunks (1)

`fetchPreferencesThunk` → `userService.getPreferences()` → Redux + localStorage + next-themes.

## Preference sync (4-source pipeline)

```
API  ──►  Redux  ──►  localStorage  ──►  next-themes
```

Triggers:
- Login / app mount → `fetchPreferencesThunk()`.
- Navbar toggle → Redux + localStorage (immediate) → API (debounced 500 ms).
- Profile settings page → same debounced API call + explicit "Save" button.
- Logout → clears auth only; **keeps** theme/lang (user comfort).

## When Redux vs React Query

| Use case | Tool |
|----------|------|
| Auth (user + tokens) | Redux |
| Preferences (theme / language / sidebar) | Redux |
| Server data (users, domain entities, orders, …) | React Query |
| Mutations | React Query |
| Form state | React Hook Form |

## Related

- `frontend/api-client.md` — `Accept-Language` header reads `settings_language`
- `frontend/tanstack-hooks.md`
- `frontend/theme-sync.md`
