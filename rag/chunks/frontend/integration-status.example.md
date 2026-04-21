---
source: KNOWLEDGE-FRONTEND.md
sections: "§ Page-by-Page Wiring Status"
last_synced: YYYY-MM-DD
tokens_estimate: 800
related: [admin-pages, member-pages, instructor-pages, public-pages]
---

# Integration Status — Per Page

> **Example chunk.** Populate your page count + wiring status.

**Totals:** ~N pages. **Real API ~X. Mock ~Y. Static ~Z. Placeholder ~W. Template/demo ~V.**

Legend:

| Symbol | Meaning |
|--------|---------|
| ✅ Real API | Fully wired to backend |
| 🧱 Mock | FE hardcoded data |
| 📄 Static | No dynamic data |
| 🚧 Placeholder | "Coming soon" / empty state |
| 🎨 Template | UI-kit demo page |

## Matrix (template)

| # | Path | Status |
|---|------|--------|
| 1 | `/` | ✅ + static |
| 2 | `/login` | ✅ |
| 3 | `/register` | ✅ |
| … | `/pelatihan(/[slug])` | ✅ |
| … | `/dashboard(/kelas[(/[id])], /modul/[id], /checkout, /orders(/[id]), /enrollments, /profil, /sertifikat(/[id]))` | ✅ (fill per page) |
| … | `/admin(/dashboard, /users, /roles, /{{domain}}, /enrollments, /orders, /submissions, /payment-settings, /certificates, /classes, /audit-log, /settings)` | ✅ or placeholder |
| … | `/instructor(/dashboard, /classes(/[id]), /materials(/[id]/edit))` | ✅ |

## Items still on the roadmap

Document what's NOT built yet. In the the target project showcase:
- Quiz/checkpoint submission + scoring.
- Real-time notifications (WebSocket / SSE).
- Reports & analytics UI.

## How to update

When `knowledge-writer` re-chunks from your `KNOWLEDGE-FRONTEND.md` §10, fill the real numbers + the row-per-page matrix. Keep it ≤ ~150 lines — if your app has hundreds of pages, summarise by group instead.

## Related

- `overview/status.md`
- `frontend/admin-pages.md`, `frontend/member-pages.md`, `frontend/instructor-pages.md`, `frontend/public-pages.md`
