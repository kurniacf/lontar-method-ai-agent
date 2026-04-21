---
source: KNOWLEDGE-FRONTEND.md
sections: "§ Auth Flow"
last_synced: YYYY-MM-DD
tokens_estimate: 750
related: [api-client, redux-slices]
---

# Auth Flow (Frontend)

## Registration

```
/register → registerThunk (POST /auth/register)
  → redirect /verify-otp?email=...&purpose=email_verify
  → 6-digit OTP → POST /auth/verify-otp
  → success → redirect /login
```

## Login

```
/login → loginThunk (POST /auth/login)
  → stores tokens (localStorage + cookies + Redux)
  → redirect selectDashboardPath(role)
```

"Remember me" — backend returns a 30-day refresh token; FE stores same, cookie `has_refresh_token` gets 30-day `max-age`.

## OAuth

```
/login → click {{provider}} → POST /auth/oauth2/url
  → browser redirect → provider → callback
  → backend redirects to /auth/callback?access_token=...&refresh_token=...
  → setTokensFromCallback (Redux) → fetchProfileThunk → redirect to dashboard
```

## Password reset

```
/forgot-password → POST /auth/send-reset-password
  → /verify-otp?purpose=reset_password → POST /auth/verify-otp → returns resetToken
  → /reset-password?token=...&email=... → POST /auth/reset-password
  → redirect /login
```

## Auto-refresh

See `frontend/api-client.md` § "401 refresh flow".

## App boot

```
Mount → <AuthInitializer>
  → initializeAuthThunk:
     - tokenStorage.hasTokens()?
       - no  → mark initialized (unauth), hide splash
       - yes → getProfileDirect()
         - success → authenticated
         - network error → OFFLINE_INIT (keep authenticated)
         - 401 → refresh → retry → still 401 → clearTokens
  → isInitialized=true → hide <SplashScreen>
  → if authenticated: fetchPreferencesThunk() → sync theme/lang
```

## Multi-tab logout

Navbar listens `window 'storage'` event on `access_token`. If cleared in another tab → dispatch `resetAuth()`.

## CAPTCHA

Component: `src/shared/components/ui/captcha.tsx` — `@marsidev/react-turnstile` wrapper.
- Used on `/login` + `/register`.
- Auto-detects theme (`theme: 'auto'`).
- If `NEXT_PUBLIC_TURNSTILE_SITE_KEY` missing → auto-verify with dummy token (dev mode).
- Reset via `captchaRef.current?.reset()` after failed login/register — token is single-use.
- Test key (always pass): `1x00000000000000000000AA`.

## Key files

- `src/store/slices/authSlice.ts` — state + thunks + selectors.
- `src/core/services/auth-service.ts` — service methods.
- `src/core/api/client.ts` — interceptors.
- `src/core/api/token-storage.ts` — persistence.
- `src/shared/components/auth-initializer.tsx` — boot sequence.
- `src/middleware.ts` — server-side route guard.

## Related

- `frontend/api-client.md`
- `frontend/redux-slices.md`
- `backend/auth-rbac.md`
