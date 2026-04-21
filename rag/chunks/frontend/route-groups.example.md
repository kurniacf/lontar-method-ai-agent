---
source: KNOWLEDGE-FRONTEND.md
sections: "§ Route groups — Summary"
last_synced: YYYY-MM-DD
tokens_estimate: 700
related: [admin-pages, member-pages, instructor-pages, public-pages]
---

# Route Groups — Summary

> **Example chunk.** Populate page counts + representative paths per group.

## (public) — ~N pages

Landing + auth + catalog + info. See `frontend/public-pages.md`.

Representative: `/`, `/login`, `/register`, `/register/verify-notice`, `/verify-otp`, `/verify-email`, `/forgot-password`, `/reset-password`, `/auth/callback`, catalog pages, `/tentang`, `/kontak`, `/unauthorized`, verify endpoints (if credentialing).

## (dashboard) — ~N pages (member)

Stats, cart, orders, enrollments, profile, certificates. See `frontend/member-pages.md`.

Representative: `/dashboard`, `/dashboard/kelas(/[id])`, `/dashboard/modul/[id]`, `/dashboard/cart`, `/dashboard/checkout`, `/dashboard/orders(/[id])`, `/dashboard/enrollments`, `/dashboard/profil`, `/dashboard/sertifikat(/[id])`, `/dashboard/explore`, `/dashboard/settings`. Plus template/demo pages.

## (admin) — ~N pages

User mgmt, roles, domain admin, orders, enrollments, audit, payment settings. See `frontend/admin-pages.md`.

Representative: `/admin/dashboard`, `/admin/users(/[code] / /create)`, `/admin/roles(/[id]/edit)`, `/admin/{{domain}}(/create / /[id] / /[id]/edit / /[id]/{{children}}/[childId])`, `/admin/{{domain}}/categories`, admin certificates / classes (if applicable), `/admin/enrollments`, `/admin/orders`, `/admin/submissions`, `/admin/payment-settings`, `/admin/audit-log`, `/admin/settings`.

## (instructor) — ~N pages

Dashboard + teaching view. See `frontend/instructor-pages.md`.

Representative: `/instructor/dashboard`, `/instructor/classes(/[id])`, `/instructor/materials(/[id]/edit)`.

## Layout components

- `(public)/layout.tsx` — conditional: auth pages get alt layout (split-screen w/ branding), marketing/catalog get `<Navbar>` + `<Footer>`.
- `(dashboard)/layout.tsx` = `(admin)/layout.tsx` = `(instructor)/layout.tsx` — all use `<UnifiedSidebar>` + `<DashboardHeader>`. Sidebar collapses on medium breakpoints.

## Related

- Per-group page tables in the files above.
- `frontend/integration-status.md` — real-API vs placeholder status.
