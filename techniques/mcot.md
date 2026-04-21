# Multimodal Chain of Thought (M-CoT)

> Combine reasoning across multiple modalities: code logic, architecture, UI/UX, and data flow.

## When to Use
- Fullstack features (FE + BE + DB)
- UI changes that affect data flow
- Debugging issues that span client and server

## Format
```
Reason across all layers simultaneously:

DATA:    What data structure is needed? (entity/types)
API:     What endpoints handle this data? (routes/services)
STATE:   How is data managed client-side? (Redux/React Query)
UI:      How does the user interact with it? (components/pages)
FLOW:    What is the complete user journey? (click → API → response → render)
```

## the target project Example: Wire /dashboard/kelas/[id] (Class Detail Page)

```
DATA:
  BE: EnrollmentResponse already has trainingId, status, progressPercentage
  BE: Need to fetch training modules + materials via TrainingUseCase
  FE: EnrollmentResponse type already defined in marketplace.ts
  FE: Need TrainingDetail type (already exists in training-management.ts)

API:
  Existing: GET /enrollments/:id → returns enrollment with training info
  Missing: Need enrollment detail to include training modules
  Options: (a) Expand enrollment response, (b) Separate call to GET /trainings/:id
  Decision: (b) Two calls — enrollment + training detail (separation of concerns)

STATE:
  FE: useMyEnrollmentDetail(id) → enrollment data (exists in use-marketplace.ts)
  FE: usePublicTrainingDetail(slug) → training with modules (exists in use-trainings.ts)
  FE: Need to chain: get enrollment → extract trainingSlug → fetch training detail

UI:
  Header: Training name, status badge, progress bar
  Body: Module accordion with materials list
  Sidebar: Enrollment info (dates, code, status)
  Actions: Continue learning (→ /dashboard/modul/[materialId])

FLOW:
  /dashboard/kelas → click class card → /dashboard/kelas/[id]
  → useMyEnrollmentDetail(id) → get enrollment
  → usePublicTrainingDetail(enrollment.trainingSlug) → get modules
  → Render module tree with progress indicators
  → Click material → /dashboard/modul/[materialId]
```
