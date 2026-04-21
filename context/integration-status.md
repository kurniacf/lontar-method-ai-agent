# Integration Status — FE ↔ BE

> ✅ = Fully wired | 🔄 = Partial | 🚧 = One side only | ❌ = Not built

## Auth & Profile

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Login | `/login` | `POST /auth/login` | ✅ |
| Register | `/register` | `POST /auth/register` | ✅ |
| OTP Verify | `/verify-otp` | `POST /auth/verify-otp` | ✅ |
| Email Verify | `/verify-email` | `POST /auth/verify-email` | ✅ |
| Forgot Password | `/forgot-password` | `POST /auth/send-reset-password` | ✅ |
| Reset Password | `/reset-password` | `POST /auth/reset-password` | ✅ |
| OAuth Google/GitHub | `/auth/callback` | `GET /auth/oauth2/:provider/callback` | ✅ |
| Profile View/Edit | `/dashboard/profil` | `GET/PUT /profile` | ✅ |
| Avatar Upload | `/dashboard/profil` | `POST /profile/avatar` | ✅ |
| Change Password | `/dashboard/profil` | `PUT /profile/change-password` | ✅ |
| Preferences | `/dashboard/profil` | `GET/PUT /profile/preferences` | ✅ |
| Sessions | `/dashboard/profil` | `GET/DELETE /profile/sessions` | ✅ |

## User Management (Admin)

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| User List + Stats | `/admin/users` | `GET /users`, `GET /users/stats` | ✅ |
| Create User | `/admin/users/create` | `POST /users` | ✅ |
| User Detail/Edit | `/admin/users/[code]` | `GET/PUT /users/:code` | ✅ |
| Status Ops | `/admin/users/[code]` | `PUT /users/:code/(activate\|ban\|...)` | ✅ |
| Bulk Ops | `/admin/users` | `POST /users/bulk/*` | ✅ |
| Export | `/admin/users` | `POST /users/export` | ✅ |
| Roles | `/admin/roles` | `GET /roles` | ✅ |
| Role Edit | `/admin/roles/[id]/edit` | `PUT /roles/:id` + permissions | ✅ |

## Training Management (Admin)

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Training List | `/admin/training` | `GET /admin/trainings` | ✅ |
| Create Training | `/admin/training/create` | `POST /admin/trainings` | ✅ |
| Training Detail | `/admin/training/[id]` | `GET /admin/trainings/:id` | ✅ |
| Edit Training | `/admin/training/[id]/edit` | `PUT /admin/trainings/:id` | ✅ |
| Publish/Archive | `/admin/training/[id]` | `PUT /admin/trainings/:id/*` | ✅ |
| Material Editor | `/admin/.../materials/[materialId]` | `PUT /admin/materials/:id` | ✅ |
| Categories | `/admin/training/categories` | CRUD `/admin/training-categories` | ✅ |
| Submissions Review | `/admin/submissions` | `GET/PUT /admin/material-submissions` | ✅ |

## Public Catalog

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Training List | `/pelatihan` | `GET /trainings` | ✅ |
| Training Detail | `/pelatihan/[slug]` | `GET /trainings/:slug` | ✅ |
| About Page | `/tentang` | — | 🚧 Mock data |
| Contact Page | `/kontak` | — | 🚧 Mock data |

## Marketplace

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Cart | `/dashboard/cart` | `GET/POST/DELETE /cart` | ✅ |
| Checkout | `/dashboard/checkout` | `POST /orders` | ✅ |
| My Orders | `/dashboard/orders` | `GET /orders` | ✅ |
| Order Detail | `/dashboard/orders/[id]` | `GET /orders/:id` | ✅ |
| Payment Proof | `/dashboard/orders/[id]` | `POST /orders/:id/payment-proof` | ✅ |
| My Enrollments | `/dashboard/enrollments` | `GET /enrollments` | ✅ |
| Admin Orders | `/admin/orders` | `GET /admin/orders` | ✅ |
| Admin Enrollments | `/admin/enrollments` | `GET /admin/enrollments` | ✅ |
| Payment Settings | `/admin/payment-settings` | CRUD `/admin/payment-settings` | ✅ |

## Member Learning

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Dashboard Stats | `/dashboard` | `GET /profile/dashboard` | ✅ |
| My Classes List | `/dashboard/kelas` | `GET /enrollments` | ✅ |
| Class Detail | `/dashboard/kelas/[id]` | `GET /enrollments/:id` | 🚧 FE placeholder |
| Module Viewer | `/dashboard/modul/[id]` | `GET /admin/materials/:id` | ✅ |
| Quiz/Checkpoint | `/dashboard/checkpoint/[id]` | — | 🚧 FE mock, BE not built |
| Certificates | `/dashboard/sertifikat` | `GET /certificates` (stub) | 🚧 FE placeholder |
| Material Progress | — | `PUT /materials/:materialId/progress` | 🚧 BE only |

## Instructor

| Feature | FE Page | BE Endpoint | Status |
|---------|---------|-------------|--------|
| Dashboard Stats | `/instructor/dashboard` | `GET /instructor/dashboard/stats` | ✅ |
| Classes | `/instructor/classes` | — | 🚧 FE placeholder |
| Material Submissions | `/instructor/materials` | `POST /instructor/material-submissions` | 🚧 FE placeholder, BE ready |

## Not Built (❌)

| Feature | Notes |
|---------|-------|
| Certificate Generation | PDF generation after course completion |
| Payment Gateway | Midtrans/Xendit integration (config scaffolded) |
| Real-time Notifications | WebSocket/SSE |
| Reports & Analytics | Training, certificate, financial reports |
| Admin Audit Log Page | UI for system audit logs |
