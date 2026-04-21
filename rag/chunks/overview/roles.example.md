---
source: KNOWLEDGE.md
sections: "§ RBAC / Roles / Auth System"
last_synced: YYYY-MM-DD
tokens_estimate: 600
related: [purpose, status, backend/auth-rbac]
---

# Roles & Permissions — Summary

> **Example chunk.** Populate with your own roles, hierarchy levels, and permission catalog.

## Static system roles

| Role | Hierarchy level | Scope (one line) |
|------|-----------------|------------------|
| **{{superadmin}}** | 100 | Full system access + role/permission management |
| **{{admin}}** | 80 | User + content + marketplace administration |
| **{{instructor}}** | 50 | Teaching, content contribution |
| **{{member}}** | 10 | End-user access |

- Hierarchy rule: a user can only modify targets with a **lower** hierarchy level.
- `IsSystem=true` roles (if your model has this flag) cannot be deleted.
- Role changes invalidate Redis permission cache.

## Permissions catalog

Fill with your real permissions, grouped by module.

| Module | Permissions |
|--------|------------|
| users | view, create, edit, delete, manage_roles, ban, export, bulk_actions |
| roles | view, create, edit, delete, manage, manage_permissions |
| {{domain_module_1}} | {{view, create, edit, delete, …}} |
| {{domain_module_2}} | {{…}} |
| audit_log | view, export |
| reports | view, export |
| profile | edit, change_password |

Total count: {{N}} permissions across {{M}} modules.

## Middleware (backend)

```go
RequireRole("superadmin")        // exact role name
RequireMinHierarchy(50)          // numeric threshold
RequirePermission("users.edit")  // permission string (Redis-cached, 5 min TTL)
```

Details + caching behaviour live in `backend/auth-rbac.md`.

## Related

- `overview/status.md` — which subsystems are gated behind which permissions today
- `backend/auth-rbac.md` — middleware internals
- `backend/redis.md` — cache-key lifecycle
