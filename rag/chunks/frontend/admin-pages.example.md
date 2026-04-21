---
source: KNOWLEDGE-FRONTEND.md
sections: "§ (admin) Route Group"
last_synced: YYYY-MM-DD
tokens_estimate: 1100
related: [tanstack-hooks, components]
---

# Admin Pages

> **Example chunk.** Populate with your per-page wiring.

Layout: `src/app/(admin)/layout.tsx` — UnifiedSidebar (admin menus) + DashboardHeader. All pages use **real API** unless noted.

## Typical paths

| Path | Hooks / services |
|------|-------------------|
| `/admin/dashboard` | `useAdminDashboardStats()` |
| `/admin/users` | `useUsers()`, `useUserStats()`, activate/deactivate/ban mutations, bulk ops, export |
| `/admin/users/create` | `useCreateUser()` |
| `/admin/users/[code]` | `useUserDetail()`, status/role mutations |
| `/admin/roles` | `useRoles()` — hierarchy + user count + perm count |
| `/admin/roles/[id]/edit` | `useRoleDetail()`, `useUpdateRole()`, `usePermissions()`, `useAssignPermissions()` |
| `/admin/{{domain}}` | `useAdmin<Domain>s()`, publish/unpublish/archive/delete |
| `/admin/{{domain}}/create` | `useCreate<Domain>()` |
| `/admin/{{domain}}/[id]` | Detail + child CRUD |
| `/admin/{{domain}}/[id]/edit` | Edit form |
| `/admin/certificates(/[id])` | `useAdminCertificates()`, stats, generate/bulk/revoke/regenerate (if credentialing) |
| `/admin/classes(/[id] / create)` | `useAdminClasses()`, status transitions (if batch-based) |
| `/admin/enrollments` | Admin enrollments CRUD |
| `/admin/orders` | Admin orders + verify payment |
| `/admin/payment-settings` | Tabs: Transfer Manual + Payment Gateway |
| `/admin/audit-log` | `useAuditLogs()`, stats, actions |
| `/admin/settings` | Placeholder |

## Patterns

### DataTable pattern

```ts
const [search, setSearch] = useState('');
const debouncedSearch = useDebounce(search, 500);
const [page, setPage] = useState(1);
const [filters, setFilters] = useState({...});

const { data, isLoading } = useUsers({ page, limit: 10, search: debouncedSearch, ...filters });

<DataTable columns={columns} data={data?.data || []} />
// Pagination from data?.meta
```

Features: debounced search (500 ms), column sorting, Select filters, pagination, row checkboxes for bulk, action dropdown per row.

### Confirm-dialog for destructive actions

```tsx
<ConfirmDialog
  title="Delete?"
  description="This cannot be undone."
  onConfirm={handleDelete}
  variant="destructive"
/>
```

## Related

- `frontend/components.md` — DataTable / ConfirmDialog components
- `frontend/tanstack-hooks.md`
- `frontend/integration-status.md` — wiring status
