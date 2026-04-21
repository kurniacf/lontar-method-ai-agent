---
source: KNOWLEDGE-FRONTEND.md
sections: "§ (instructor) Route Group"
last_synced: YYYY-MM-DD
tokens_estimate: 450
related: [tanstack-hooks]
---

# Instructor Pages

Layout: `src/app/(instructor)/layout.tsx` — UnifiedSidebar (instructor menus) + DashboardHeader. Min role level: 50.

| Path | Hooks / status |
|------|----------------|
| `/instructor/dashboard` | `useInstructorDashboardStats()` |
| `/instructor/classes` | `useInstructorClasses()` |
| `/instructor/classes/[id]` | `useInstructorClassDetail()`, `useClassParticipants()` |
| `/instructor/materials` | `useInstructorMaterials()` (BE-ready placeholder if UI not wired) |
| `/instructor/materials/[id]/edit` | `useInstructorMaterial()`, `useInstructorUpdateMaterial()` — content-only edit, class-scoped access |

## Access control

- Middleware enforces `role_level >= 50`.
- `useInstructorClasses()` / `useInstructorMaterials()` automatically scope to classes the user is assigned to.
- `useInstructorMaterial(id)` returns 403 if the material doesn't belong to a class the user teaches.

## Related

- `backend/handlers-routes.md` — instructor routes
- `backend/auth-rbac.md` — permission enforcement
