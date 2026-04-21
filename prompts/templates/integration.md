# Template: FE ↔ BE Integration (Wiring)

## BDI Frame

### Beliefs
```
Read: ai-agent/context/api-map.md
Read: ai-agent/context/integration-status.md
Read: ai-agent/context/tech-stack.md
```

### Desires
```
Wire: [PAGE_PATH] to [BE_ENDPOINT]
Current status: [🚧 FE placeholder | 🚧 BE only | 🔄 Partial]
Target status: ✅ Fully integrated
```

### Intentions
```
Technique: M-CoT (reason across all layers)
Chain: chains/fullstack-wiring.md
```

---

## Prompt Template

```
## Integration Target
FE Page: [PAGE_PATH]
BE Endpoint(s): [ENDPOINT_LIST]
Current status: [STATUS]

## Pre-flight Check

1. BE endpoint exists and works?
   - Test with curl/Swagger: [ENDPOINT]
   - Response format: [SAMPLE_RESPONSE]

2. FE service method exists?
   - File: <frontend-folder>/src/core/services/[SERVICE].ts
   - Method: [METHOD_NAME]
   - If missing: create it (match BE endpoint exactly)

3. FE type matches BE response?
   - File: <frontend-folder>/src/core/types/[TYPE_FILE].ts
   - Check snake_case → camelCase conversion
   - Compare fields 1:1

4. FE hook exists?
   - File: <frontend-folder>/src/core/hooks/[HOOK_FILE].ts
   - Hook: [HOOK_NAME]
   - If missing: create React Query hook wrapping service method

## Wiring Steps (M-CoT)

DATA:
  - BE returns: [RESPONSE_TYPE]
  - FE expects: [FE_TYPE]
  - Match? [YES | NO — list mismatches]

SERVICE:
  - Method: [SERVICE].ts → [METHOD_NAME]
  - HTTP: [METHOD] [PATH]
  - Params: [PARAMS]

HOOK:
  - Query key: ['[RESOURCE]', params]
  - Hook: use[Name](params)
  - Cache invalidation: [WHAT_TO_INVALIDATE_ON_MUTATION]

PAGE:
  - File: [PAGE_PATH]
  - Replace mock/static data with hook call
  - Handle: loading (Skeleton), error (toast), empty (EmptyState)

UI:
  - Components needed: [EXISTING_COMPONENTS_TO_USE]
  - Any new components? [DESCRIBE]
```

## Verification Checklist

- [ ] `curl` or Swagger confirms BE returns expected data
- [ ] FE type fields match BE JSON fields (after snake→camel)
- [ ] Service method uses correct HTTP method and path
- [ ] Hook wraps service correctly with proper query key
- [ ] Page imports and uses hook (not mock data)
- [ ] Loading state renders skeleton
- [ ] Error state shows toast
- [ ] Empty state shows appropriate message
- [ ] Pagination works (if applicable)
- [ ] Mutations invalidate correct query keys
- [ ] Both dev servers running: `make dev` (BE) + `pnpm dev` (FE)
- [ ] Tested with seed user login
