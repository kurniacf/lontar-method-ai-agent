# Rules — Naming Conventions

## Language split

| Layer | Convention | Example |
|-------|-----------|---------|
| DB column / JSON tag / route path | snake_case | `training_program_id`, `/payment-settings` |
| Go exported | PascalCase | `TrainingProgram`, `AdminListClasses` |
| Go unexported | camelCase | `trainingRepo`, `enrollmentCtx` |
| Go packages | short lowercase | `usecase`, `repository`, `media` |
| TS variables + functions | camelCase | `useAdminClasses`, `formatRupiah` |
| TS components + types | PascalCase | `AdminClassCard`, `ClassResponse` |
| TS files | kebab-case | `admin-classes.tsx`, `use-certificates.ts` |
| Route paths (URL) | kebab-case plural | `/admin/payment-settings`, `/training-categories` |
| Route segments (NextJS folders) | kebab-case | `src/app/(admin)/admin/training-categories/` |

## Route paths

- **Member routes in Indonesian:** `/pelatihan`, `/kelas`, `/profil`, `/sertifikat`, `/modul`.
- **Admin routes in English:** `/admin/users`, `/admin/training`, `/admin/classes`.
- **API endpoints plural + kebab:** `/admin/material-submissions`, `/admin/training-categories`.

## Entity codes

Uppercase prefix + date + seq:

| Prefix | Entity | Example |
|--------|--------|---------|
| `US{DDMMYY}{role}{seq}` | User | `US210426SA00001` |
| `TP{DDMMYY}{short}{seq}` | TrainingProgram | `TP210426DPO00001` |
| `ORD{MMYY}{seq}` | Order | `ORD042600001` |
| `ENR{MMYY}{seq}` | Enrollment | `ENR042600001` |
| `CERT{YY}{seq}` | Certificate | `CERT2600001` |
| `CLS{MMYY}{seq}` | Class | `CLS042600001` |

Role suffixes: `SA` (superadmin), `AD` (admin), `IN` (instructor), `MB` / `ME` (member).

## Files

### Backend

- Entity: `<name>.go` — e.g. `training_program.go`.
- Repo: `<name>_repository.go`.
- UseCase: `<name>_usecase.go`.
- Handler: `<name>_handler.go`.
- Test: `<name>_test.go` alongside.
- Migration: `NNNNNN_<verb>_<noun>.up.sql` / `.down.sql`.
- Seeder: `<name>_seeder.go`.

### Frontend

- Page: `page.tsx` (inside a feature folder).
- Layout: `layout.tsx`.
- Component: `<name>.tsx` — kebab-case filename, PascalCase export.
- Hook: `use-<domain>.ts`.
- Service: `<domain>-service.ts`.
- Type: `<domain>.ts`.
- Redux slice: `<name>Slice.ts` (camelCase exception for historical reasons).

## Commit scopes

See `skills/commit-crafting.md`: `auth`, `training`, `user`, `admin`, `dashboard`, `instructor`, `marketplace`, `ui`, `config`, `deps`, `editor`, `quiz`, `i18n`, `class`, `certificate`, `syllabus`, `audit`.

## Translation keys

Dot-nested, camelCase leaves:

```
common.save
auth.loginTitle
nav.trainingPrograms
validation.emailInvalid
```

Mirror structure between `id.ts` and `en.ts`.

## Import aliases

- `@/core/*` → `src/core/*`
- `@/shared/*` → `src/shared/*`
- `@/store` → `src/store/*`

## DON'T

- ❌ Indonesian in Go code identifiers (`namaUser`, `pelatihanRepo`).
- ❌ Mixed-case route paths (`/Admin/Users`, `/paymentSettings`).
- ❌ `helpers/`, `utils/`, `common/` dumping grounds — put in domain folder.
- ❌ Plural → singular renames without a migration plan.
