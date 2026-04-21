# Skill — API Design (REST conventions)

## Path conventions

- Base: `/api`.
- Resources: **kebab-case plural** — `/payment-settings`, `/training-categories`, `/material-submissions`.
- Resource IDs: UUID `:id` OR code `:code` (see entity codes in `rag/glossary.md`).
- Sub-resources nested: `/admin/classes/:id/participants`, `/admin/trainings/:id/syllabus`.
- Actions as **imperative verbs** on sub-path: `PUT /admin/classes/:id/open` (not `POST /admin/classes/:id?action=open`).

## HTTP verbs

| Verb | Use |
|------|-----|
| GET | Read (never mutates) |
| POST | Create new, OR webhook callback, OR action that isn't idempotent |
| PUT | Full update OR idempotent transition (`/publish`, `/revoke`) |
| PATCH | (Rarely used — we default to PUT + partial DTO) |
| DELETE | Soft-delete |

## Request / response shape

- **Request:** JSON body, snake_case fields. Multipart for uploads.
- **Response envelope** (always):

```json
{
  "success": true,
  "message": "Berhasil",
  "data": { ... },
  "meta": { "page": 1, "per_page": 10, "total": 100, "total_pages": 10 }
}
```

- `meta` present for list endpoints.
- `message` in Indonesian for user-facing toasts.

## snake_case ↔ camelCase rule

- **Backend** speaks snake_case (JSON tags + query params).
- **Frontend** Axios interceptor converts on the wire. FE code sees camelCase.
- Never manually convert in services — trust the interceptor. See `rules/frontend.md`.

## Error shape

```json
{
  "success": false,
  "message": "User not found",
  "error": "user not found",
  "code": 404
}
```

Use `response.Error(c, http.StatusNotFound, "User not found", err.Error())` helpers in handlers. See `skills/error-handling.md`.

## Pagination

Query params: `?page=1&per_page=10&search=&sort=created_at&order=desc`.

Default `per_page=10`. Max `per_page=100` (enforced in usecase).

## Filters

Kebab-case query keys that mirror entity fields. Multiple values → CSV.

```
GET /admin/classes?status=active,registration_open&training_id=<uuid>
```

## Auth

`Authorization: Bearer <access_token>`. All routes auth-gated by default; mark public explicitly in `route.go`.

## RBAC

Handler registration **must** specify the permission:

```go
admin := api.Group("/admin").Use(mw.RequireAuth(), mw.RequirePermission("classes.create"))
admin.POST("/classes", classHandler.AdminCreateClass)
```

See `skills/rbac-change.md` before adding a new permission.

## Swagger

All new handlers need swaggo annotations:

```go
// @Summary    Create a class
// @Tags       admin-classes
// @Accept     json
// @Produce    json
// @Security   BearerAuth
// @Param      body body model.CreateClassRequest true ""
// @Success    201 {object} response.Success{data=model.ClassResponse}
// @Failure    400 {object} response.Error
// @Router     /admin/classes [post]
```

After adding: `make swagger`.

## Backward compatibility

- Don't rename fields in responses without a deprecation pass.
- Don't remove routes without notice + a redirect or 410 Gone.
- Version bumps (`/api/v2`) only for breaking changes we can't redirect through.

## Related

- `skills/error-handling.md`
- `rag/chunks/backend/handlers-routes.md`
- `rules/security.md`
