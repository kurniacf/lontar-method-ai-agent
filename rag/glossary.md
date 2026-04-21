# Glossary — Project Terminology

Use these exact terms in code, comments, docs.

## Standards & domain

| Term | Meaning |
|------|---------|
| **ISO 27001:2022** | Information Security Management System (ISMS) standard |
| **ISO 22301:2019** | Business Continuity Management System (BCMS) standard |
| **ISO 9001:2015** | Quality Management System (QMS) standard |
| **GDPR** | EU General Data Protection Regulation (basis for DPO certification) |
| **DPO** | Data Protection Officer — flagship seeded training program |
| **SKKNI** | Standar Kompetensi Kerja Nasional Indonesia (national work competency standard) |
| **BNSP** | Badan Nasional Sertifikasi Profesi (national professional certification body) |
| **KKNI** | Kerangka Kualifikasi Nasional Indonesia (national qualification framework; integer levels) |

## Platform

| Term | Meaning |
|------|---------|
| **{{ORGANIZATION_NAME}}** | The operating organization (replace with your own) |
| **example.com** | Placeholder production domain (replace with your own) |
| **example.com** (seed email) | Placeholder email domain for system users |

## Entities

| Term | Meaning |
|------|---------|
| **Training / TrainingProgram** | A course (e.g. DPO). Can be sold self-paced or as a class. |
| **Class** | A batch of a training (e.g. "Batch April 2026") with instructor + schedule. |
| **Enrollment** | A user's access to a training — either self-paced or class-based (`EnrollmentType`). |
| **Self-paced** | Unlimited-access enrollment; no class, no fixed schedule. |
| **Certificate — Completion** | Single-signature cert issued for self-paced completion. |
| **Certificate — Competency** | Dual-signature cert issued for class-based completion (trainer + asesor). |
| **Asesor** | Second signatory on competency certificates (usually an external BNSP-appointed assessor). |
| **Syllabus** | 1:1 with Training — publishable curriculum outline, objectives, assessment, references. |
| **Module** | Top-level unit of a training. Contains sub-modules and/or materials. |
| **SubModule** | Optional middle layer. |
| **Material** | Leaf content — article / video / document / quiz / assignment. |
| **MaterialSubmission** | Instructor-proposed new/update material pending admin review. |

## UI & flow terms

| Term | Meaning |
|------|---------|
| **Segera** | "Coming Soon" — pre-launch stats placeholder on landing. |
| **Transfer Manual** | Bank-transfer payment method (manual proof upload + admin verify). |
| **Bayar Online** | Midtrans Snap payment method. |
| **Remember me** | 30-day refresh-token cookie option on login. |

## Code identifiers

| Prefix | Meaning |
|--------|---------|
| `US{DDMMYY}{role-suffix}{seq}` | User code (e.g. `US210426SA00001`) |
| `TP{DDMMYY}{code}{seq}` | Training program code |
| `ORD{MMYY}{seq}` | Order code |
| `ENR{MMYY}{seq}` | Enrollment code |
| `CERT{YY}{seq}` | Certificate code |
| `CLS{MMYY}{seq}` | Class code |

## Role suffixes

| Suffix | Role |
|--------|------|
| `SA` | superadmin |
| `AD` | admin |
| `IN` | instructor |
| `MB` / `ME` | member |

## Indonesian UI copy conventions

- Member-facing routes use Indonesian slugs (`/pelatihan`, `/kelas`, `/profil`, `/sertifikat`).
- Admin routes stay in English (`/admin/users`, `/admin/training`).
- Error messages, button labels, empty states → **Indonesian** on member pages.
- Code identifiers, comments, commit messages → **English**.
