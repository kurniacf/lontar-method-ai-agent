# Template: Feature Development

## BDI Frame

### Beliefs (load before starting)
```
Read: ai-agent/context/project-state.md
Read: ai-agent/context/tech-stack.md
Read: ai-agent/context/api-map.md (if API involved)
```

### Desires
```
Build [FEATURE_NAME] for [DOMAIN: auth|training|marketplace|user|instructor]
Scope: [FE_ONLY | BE_ONLY | FULLSTACK]
Affected roles: [superadmin|admin|instructor|member]
```

### Intentions
```
Technique: CoT + HTD (standard) | RTE (complex) | ZCF (novel)
Chain: [chains/frontend-feature.md | chains/backend-feature.md | chains/fullstack-wiring.md]
```

---

## Prompt Template

```
## Context
Project: the target project LMS monorepo (Next.js 14 + Go Gin)
Feature: [FEATURE_NAME]
Domain: [DOMAIN]
Scope: [FE_ONLY | BE_ONLY | FULLSTACK]

## Current State
[Brief description of what exists now — check integration-status.md]

## Requirements
1. [REQUIREMENT_1]
2. [REQUIREMENT_2]
3. [REQUIREMENT_3]

## Constraints
- Follow existing patterns (Clean Architecture BE, service→hook→page FE)
- Match existing code style (check similar features)
- [ADDITIONAL_CONSTRAINT]

## Plan (fill before coding)

### Backend (if applicable)
- Entity: [FILE_PATH] — [CHANGES]
- Migration: [MIGRATION_NAME]
- Repository: [FILE_PATH] — [METHODS]
- UseCase: [FILE_PATH] — [METHODS]
- Handler: [FILE_PATH] — [METHODS]
- Route: [FILE_PATH] — [NEW_ROUTES]
- Swagger: [ANNOTATIONS]

### Frontend (if applicable)
- Type: [FILE_PATH] — [NEW_TYPES]
- Service: [FILE_PATH] — [NEW_METHODS]
- Hook: [FILE_PATH] — [NEW_HOOKS]
- Page: [FILE_PATH] — [CHANGES]
- Component: [FILE_PATH] — [NEW_COMPONENTS]

## Implementation Order
1. [STEP_1]
2. [STEP_2]
3. [STEP_3]
```

## Verification Checklist

- [ ] Entity/type matches DB schema
- [ ] Migration has both up AND down
- [ ] Handler has Swagger annotations
- [ ] FE service method matches BE endpoint (HTTP method, path, request/response)
- [ ] FE type matches BE response JSON (after snake→camel conversion)
- [ ] React Query hook invalidates correct cache keys on mutation
- [ ] Page handles loading, error, and empty states
- [ ] RBAC: correct middleware on BE route, correct role check on FE
- [ ] No hardcoded strings (use i18n for user-facing text)
- [ ] `make swagger` runs without error (BE)
- [ ] `pnpm typecheck` passes (FE)
