# Parallel Task Execution

> Safe parallel development rules for 2+ terminals.

## Domain Ownership

| Domain | BE Files | FE Files | Notes |
|--------|----------|----------|-------|
| Auth | `internal/*/user*` (auth parts) | `store/slices/authSlice.ts`, `services/auth-service.ts` | Rarely parallel |
| Users | `internal/*/user*` | `hooks/use-users.ts`, `app/(admin)/admin/users/**` | Safe to parallel |
| Training | `internal/*/training*` | `hooks/use-trainings.ts`, `app/(admin)/admin/training/**` | Safe to parallel |
| Marketplace | `internal/*/cart*,order*,enrollment*` | `hooks/use-marketplace.ts`, `app/(dashboard)/dashboard/cart/**` | Safe to parallel |
| Roles | `internal/*/role*` | `app/(admin)/admin/roles/**` | Small scope |

## Safe Parallel Patterns

### Pattern 1: BE + FE Same Feature (Most Common)
```
Terminal A (BE): Build quiz submission API
Terminal B (FE): Build quiz player UI (mock data initially)

No conflict because:
- A edits <backend-folder>/ only
- B edits <frontend-folder>/ only
- Contract agreed upfront
```

### Pattern 2: Two FE Features (Different Domains)
```
Terminal A: Wire /admin/enrollments page
Terminal B: Wire /instructor/materials page

No conflict because:
- A edits: app/(admin)/admin/enrollments/, hooks/use-marketplace.ts
- B edits: app/(instructor)/instructor/materials/, hooks/use-trainings.ts
- Different hook files, different page files
```

### Pattern 3: Two BE Features (Different Domains)
```
Terminal A: Build certificate entity + API
Terminal B: Build quiz entity + API

No conflict because:
- Different entity files, different handler files
- SHARED: route.go (merge carefully), container.go (merge carefully)
- Rule: only one terminal edits route.go at a time
```

## Conflict-Prone Files (Never Edit Simultaneously)

| File | Risk | Mitigation |
|------|------|------------|
| `route.go` | Route registration | One terminal adds routes at a time |
| `container.go` | DI wiring | One terminal adds dependencies at a time |
| `providers.tsx` | Provider stack | Rarely needs changes |
| `middleware.ts` | Route protection | One terminal at a time |
| `store/index.ts` | Redux config | Only if adding new slice |

## Merge Strategy

After parallel work:
1. Terminal that finishes first: commit + push
2. Terminal that finishes second: pull, resolve any conflicts
3. Conflicts are rare if domain ownership is respected
