---
source: KNOWLEDGE-FRONTEND.md
sections: "§ TanStack Query Hooks"
last_synced: YYYY-MM-DD
tokens_estimate: 1200
related: [api-client, redux-slices]
---

# TanStack React Query Hooks

All server-data fetching uses React Query via custom hooks in `src/core/hooks/*.ts`.

Query-key pattern: `['resource', params]`.

## Hook files (typical)

| File | Hooks | Scope |
|------|-------|-------|
| `use-users.ts` | ~36 | User mgmt, profile, roles, permissions, sessions, activities, bulk ops, export |
| `use-{{domain}}.ts` | ~60 | Your flagship domain (CRUD admin + public + dashboards + stats + uploads) |
| `use-marketplace.ts` | ~30 | Cart, orders (member + admin), enrollments, payment settings, checkout (w/ gateway snap token), dashboard |
| `use-certificates.ts` | ~12 | Member + admin + public verify (if credentialing) |
| `use-classes.ts` | ~14 | Admin + instructor + public (if batch-based product) |
| `use-audit-logs.ts` | ~4 | Admin audit list, detail, stats, actions |
| `use-debounce.ts` | — | `useDebounce(value, delay)` |
| `use-local-storage.ts` | — | localStorage-backed state |
| `use-media-query.ts` | — | Responsive breakpoints |
| `use-translations.ts` | — | i18n lookup |

## Typical per-domain hook set

For each CRUD resource, expect:

- `useAdmin<Resource>s(params)` — paginated list
- `useAdmin<Resource>Detail(id)` — single fetch
- `useCreate<Resource>()`, `useUpdate<Resource>()`, `useDelete<Resource>()` mutations
- Domain-specific action mutations (publish/unpublish, transition-state, revoke, etc.)
- Public read variants if applicable

## Mutation pattern

```ts
const { mutateAsync, isPending } = useCreate<Resource>();
try {
  const response = await mutateAsync(data);
  toast.success(response.message);
  router.push('/admin/<resource>s');
} catch (error: any) {
  toast.error(error?.response?.data?.message || 'Terjadi kesalahan');
}
```

## Invalidation

Mutation `onSuccess` invalidates relevant keys:

```ts
queryClient.invalidateQueries({ queryKey: ['<resource>'] });
queryClient.invalidateQueries({ queryKey: ['<resource>', code] });
```

## Related

- `frontend/api-client.md` — underlying Axios services
- `frontend/admin-pages.md` — DataTable + filter patterns
