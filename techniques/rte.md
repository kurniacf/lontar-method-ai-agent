# Recursive Thought Expansion (RTE)

> Break complex problems into sub-tasks recursively until each is simple enough to solve directly.

## When to Use
- Complex features that span multiple files/layers
- Tasks where scope is unclear until you start decomposing
- Refactoring large systems

## Format
```
Task: [COMPLEX_TASK]
├── Sub-task 1: [DECOMPOSED]
│   ├── Sub-sub-task 1a: [ACTIONABLE]
│   └── Sub-sub-task 1b: [ACTIONABLE]
├── Sub-task 2: [DECOMPOSED]
│   ├── Sub-sub-task 2a: [ACTIONABLE]
│   └── Sub-sub-task 2b: [ACTIONABLE]
└── Sub-task 3: [ACTIONABLE] (simple enough, no further decomposition)
```

**Rule**: Stop recursing when a sub-task touches ≤ 3 files.

## the target project Example: Build Certificate Feature

```
Task: Certificate Generation System
├── Backend
│   ├── Entity: certificate.go (id, userId, enrollmentId, code, pdfUrl, issuedAt, expiresAt)
│   ├── Migration: create_certificates_table
│   ├── Repository: certificate_repository.go (Create, GetByUser, GetByEnrollment)
│   ├── UseCase: certificate_usecase.go (Generate, List, Verify)
│   │   ├── PDF generation (use go-pdf library)
│   │   └── Certificate code generation (unique hash)
│   ├── Handler: certificate_handler.go (List, Download, Verify)
│   └── Route: add to route.go under authenticated group
├── Frontend
│   ├── Type: add CertificateResponse to types/training-management.ts
│   ├── Service: add to training-service.ts (getCertificates, downloadCertificate)
│   ├── Hook: add useMyCertificates() to use-trainings.ts
│   └── Page: update /dashboard/sertifikat to call real API
└── Integration
    ├── Trigger: auto-generate on enrollment.Complete()
    └── Test: complete enrollment → verify certificate created
```
