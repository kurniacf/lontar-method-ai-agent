# Skill — Error Handling (BE + FE)

## Backend — error constants

All domain errors live in `pkg/errors/errors.go`:

```go
var (
    ErrUserNotFound       = errors.New("user not found")
    ErrAccountBanned      = errors.New("account banned")
    ErrInvalidCredentials = errors.New("invalid credentials")
    // ...200+ centralized constants
)
```

Add a new constant there; never inline `errors.New("...")` in usecases.

## Handler → HTTP status mapping

```go
switch {
case errors.Is(err, appErrors.ErrUserNotFound):
    response.Error(c, http.StatusNotFound, "User tidak ditemukan", err.Error())
case errors.Is(err, appErrors.ErrAccountBanned):
    response.Error(c, http.StatusForbidden, "Akun diblokir", err.Error())
case errors.Is(err, appErrors.ErrInvalidInput):
    response.Error(c, http.StatusBadRequest, "Input tidak valid", err.Error())
default:
    response.Error(c, http.StatusInternalServerError, "Terjadi kesalahan", err.Error())
}
```

Response helpers:

- `response.Success(c, code, message, data)`
- `response.Error(c, code, message, errString)`

## Status code guide

| Status | Use |
|--------|-----|
| 400 | Validation failure, malformed request |
| 401 | Missing / invalid token (handled by middleware) |
| 403 | RBAC denial (handled by middleware) |
| 404 | Resource not found |
| 409 | Conflict (unique constraint, duplicate) |
| 422 | Well-formed but semantically invalid (e.g. enrolment on archived training) |
| 500 | Unexpected |

Don't use 500 for predictable errors — pick the right 4xx.

## Wrapping

Across boundaries, wrap with `%w`:

```go
return fmt.Errorf("train usecase: publish: %w", err)
```

Gives caller the context trail while preserving `errors.Is` / `errors.As`.

## Logging

Do **not** log in handlers (middleware does that). Do **not** log the same error at multiple layers — log once at the top, or not at all if it's a user error (4xx).

## Frontend — error shape

TanStack mutation throws `AxiosError`. Standard unwrap:

```ts
try {
  await mutateAsync(payload);
  toast.success(response.message);
} catch (error: any) {
  const message = error?.response?.data?.message
    || error?.response?.data?.error
    || 'Terjadi kesalahan';
  toast.error(message);
}
```

Do **not** swallow errors. Either show a toast, a form-level error, or rethrow.

## Form errors

- Zod resolver attaches field errors.
- Server-side validation errors should include a `field` hint; map onto `form.setError(field, { message })`.

## Global boundary

Root `<ErrorBoundary>` in `providers.tsx` catches render errors. Falls back to a dignified screen with a "Try again" button that calls `window.location.reload()`.

## Retry policy

- TanStack default: 3 retries for queries, 0 for mutations. Keep that.
- Axios: no automatic retry. Manual retry only for idempotent GETs.
- 401 refresh path is special and documented in `rag/chunks/frontend/api-client.md`.

## Non-goals

- Don't build a custom error type hierarchy. Domain errors are values, not types.
- Don't return error details that leak internals (SQL messages, stack traces) to public endpoints — summarise.

## Related

- `skills/api-design.md`
- `rag/chunks/frontend/api-client.md`
- `rag/chunks/backend/handlers-routes.md` (response envelope)
