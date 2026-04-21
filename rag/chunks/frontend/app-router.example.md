---
source: KNOWLEDGE-FRONTEND.md
sections: "§ App Router — Setup"
last_synced: YYYY-MM-DD
tokens_estimate: 800
related: [route-groups, auth-flow]
---

# App Router — Setup

> **Example chunk.** Populate with your providers, middleware, and route-group decisions.

## Root layout

`src/app/layout.tsx` sets the global font (`{{Plus Jakarta Sans}}`) and wraps children in `<Providers>`.

## Providers (`src/app/providers.tsx`)

Client component — stack order:

1. Redux `<Provider store={store}>`
2. React Query `<QueryClientProvider>` — defaults: `staleTime: 60s`, `refetchOnWindowFocus: false`
3. next-themes `<ThemeProvider>` — `attribute: "class"`, `defaultTheme: "system"`
4. Radix `<TooltipProvider>`
5. `<AuthInitializer>` — restores auth before render
6. Sonner `<Toaster>`

## Route groups

| Group | Path prefix | Layout | Who |
|-------|-------------|--------|-----|
| (public) | (none) | `Navbar` + content + `Footer` (auth pages use alt layout) | Anyone |
| (dashboard) | `/dashboard/*` | `UnifiedSidebar` + `DashboardHeader` | Any authenticated user |
| (admin) | `/admin/*` | `UnifiedSidebar` (admin/superadmin menus) | role_level ≥ 80 |
| (instructor) | `/instructor/*` | `UnifiedSidebar` (instructor menus) | role_level ≥ 50 |

## Middleware (`src/middleware.ts`)

JWT-decode only (no backend call). Reads access token from cookie; if missing and `has_refresh_token` flag is set, allows through (interceptor handles refresh).

| Route | Required level |
|-------|----------------|
| `/admin/*` | ≥ 80 |
| `/instructor/*` | ≥ 50 |
| `/dashboard/*` | any authenticated |
| public list | no auth |

Accessing `/login` while authenticated → redirect to `selectDashboardPath(role)`.
Insufficient role → redirect to `/unauthorized`.

## Auth initialization

```
Mount → AuthInitializer
  → tokenStorage.hasTokens()?
     - no  → mark initialized (unauth), hide splash
     - yes → getProfileDirect()
       - success → authenticated + fetchPreferencesThunk()
       - network error → OFFLINE_INIT (keep authenticated)
       - 401 → refresh → retry; still 401 → clearTokens
  → isInitialized = true → hide <SplashScreen>
```

## Related

- `frontend/route-groups.md`
- `frontend/auth-flow.md`
- `frontend/api-client.md`
