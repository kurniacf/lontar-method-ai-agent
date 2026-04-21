# Workflow — New Admin Page

Owner: `frontend-engineer` (BE endpoints already exist).

## 1. Prereqs

- BE endpoints exist (`/admin/<resource>` CRUD).
- Permission exists and is assigned to admin+superadmin.

If either missing, go via `workflows/new-feature.md` instead.

## 2. Chunks

- `rag/chunks/frontend/admin-pages.md`
- `rag/chunks/frontend/tanstack-hooks.md`
- `rag/chunks/frontend/components.md`

## 3. Files to create

| File | Purpose |
|------|---------|
| `src/core/types/<resource>.ts` | Types + Zod schemas |
| `src/core/services/<resource>-service.ts` | Axios methods |
| `src/core/hooks/use-<resource>.ts` | TanStack hooks |
| `src/app/(admin)/admin/<resource>/page.tsx` | List page |
| `src/app/(admin)/admin/<resource>/create/page.tsx` | Create form |
| `src/app/(admin)/admin/<resource>/[id]/page.tsx` | Detail / edit |

Use templates:
- `templates/frontend/admin-page.tsx.tpl`
- `templates/frontend/hook-query.ts.tpl`
- `templates/frontend/hook-mutation.ts.tpl`
- `templates/frontend/schema-zod.ts.tpl`

## 4. List page pattern (must match existing admin pages)

```tsx
const [search, setSearch] = useState('');
const debouncedSearch = useDebounce(search, 500);
const [page, setPage] = useState(1);
const [filters, setFilters] = useState<...>({ status: undefined });

const { data, isLoading } = useAdmin<Resource>List({ page, limit: 10, search: debouncedSearch, ...filters });

<DataTable
  columns={columns}
  data={data?.data ?? []}
  pagination={{ page, totalPages: data?.meta?.totalPages ?? 1, onPageChange: setPage }}
/>
```

## 5. Sidebar entry

Add to `src/core/config/sidebar-menu.ts` under the right category. Icon from `lucide-react`. Permission check if role-specific.

## 6. i18n

Admin strings stay English per `skills/i18n-copy.md`. Add keys only if reused across multiple admin pages.

## 7. Gates

```bash
cd <frontend-folder>
pnpm type-check
pnpm lint
pnpm dev
```

Manual: log in as `admin@example.com`, navigate via sidebar, exercise CRUD.

## 8. Knowledge

`knowledge-writer` updates `rag/chunks/frontend/admin-pages.md` with a new row.

## 9. PR

Commit: `feat(admin): add <resource> management page`. Screenshots mandatory.

## Reusable bits

- **DataTable** with checkbox column for bulk actions.
- **ConfirmDialog** for destructive rows.
- **Status badge** via `role-badge` / `status-badge` components.
- **Empty state** via `<EmptyState>` from `shared/components/dashboard/`.

## Anti-patterns

- ❌ Custom table component — use `DataTable`.
- ❌ Direct `axios.*` calls — use hooks.
- ❌ `window.confirm()` — use `ConfirmDialog`.
- ❌ Missing loading skeleton.
