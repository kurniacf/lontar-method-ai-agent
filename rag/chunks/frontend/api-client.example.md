---
source: KNOWLEDGE-FRONTEND.md
sections: "§ API Layer"
last_synced: YYYY-MM-DD
tokens_estimate: 1100
related: [auth-flow, redux-slices, tanstack-hooks]
---

# API Client (Axios)

File: `src/core/api/client.ts`.

## Instance config

```ts
axios.create({
  baseURL: env.api.baseUrl,    // NEXT_PUBLIC_API_URL, default http://localhost:3010/api
  timeout: env.api.timeout,    // NEXT_PUBLIC_API_TIMEOUT (30000 ms)
  withCredentials: true,
  headers: { 'Content-Type': 'application/json' },
});
```

## snake_case ↔ camelCase conversion

- **Request interceptor:** body + query params → snake_case. Skips FormData, Blob, File.
- **Response interceptor:** data → camelCase. Skips blob/arraybuffer responses.
- Recursive — handles nested objects + arrays.
- Helpers: `snakeToCamel`, `camelToSnake`, `convertKeysToCamelCase`, `convertKeysToSnakeCase`.

**Never manually convert** in services — rely on interceptors.

## Auth headers

Request interceptor:
1. Read access token via `tokenStorage.getAccessToken()`.
2. Attach `Authorization: Bearer <token>`.
3. Attach `Accept-Language` from `localStorage['settings_language']` (fallback `'id'`).

## 401 refresh flow

Response interceptor on 401:
1. Skip refresh for auth endpoints (`/auth/refresh-token`, `/auth/login`, `/auth/register`).
2. If no refresh token → clearTokens + redirect `/login`.
3. If refresh in progress → queue request, replay after refresh resolves.
4. Else → call `POST /auth/refresh-token` via raw axios (bypasses interceptor).
5. On success → update tokens, replay queue.
6. On 401 from refresh → clear + redirect.
7. On network error → don't destroy session (allow retry).

## Token storage (`src/core/api/token-storage.ts`)

| Method | Touches | Purpose |
|--------|---------|---------|
| `setTokens(access, refresh)` | localStorage + cookie `access_token` (dynamic max-age from JWT exp) + cookie `has_refresh_token` (30-day) | Full persist |
| `setAccessToken(access)` | localStorage + cookie | After refresh |
| `getAccessToken()` | localStorage | Read |
| `getRefreshToken()` | localStorage | Read |
| `clearTokens()` | localStorage + cookies | Logout |
| `hasTokens()` | Check localStorage | Boot check |

Cookie `access_token` syncs for Next.js middleware (server-side route guard).
Cookie `has_refresh_token` is the boolean flag middleware reads to allow "expired access, has refresh".

## Services

All in `src/core/services/`. Each method returns `Promise<ApiResponse<T>>`.

| Service | Methods (approx) |
|---------|------------------|
| `auth-service.ts` | ~13 (login, register, refresh, logout, oauth URL, verify/resend OTP, reset password, verify email, getProfile, getProfileDirect) |
| `user-service.ts` | ~39 (admin CRUD + bulk + export + role mgmt + session mgmt; member profile + prefs + password + sessions + activities + avatar) |
| `{{domain}}-service.ts` | ~N (your flagship domain) |
| `marketplace-service.ts` | ~29 (cart, orders, enrollments, payment settings, checkout) |
| `certificate-service.ts` | ~8 (if credentialing) |
| `class-service.ts` | ~13 (if batch-based) |
| `audit-log-service.ts` | ~4 |

## Response envelope

```ts
interface ApiResponse<T> {
  success: boolean;
  message: string;
  data: T;
  meta?: PaginationMeta;
}
```

## Related

- `frontend/auth-flow.md`
- `frontend/tanstack-hooks.md`
- `rules/frontend.md` — interceptor / token rules
