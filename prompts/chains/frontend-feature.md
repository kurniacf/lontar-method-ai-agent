# Chain: Frontend Feature Development

> Sequence: Plan → Type → Service → Hook → Component → Page → Test

## Prerequisites
```
Read: ai-agent/context/tech-stack.md
Read: ai-agent/context/api-map.md (if calling existing BE endpoints)
```

## Step 1: PLAN
```
Feature: [FEATURE_NAME]
Pages affected: [PAGE_PATHS]
BE endpoints needed: [ENDPOINTS or "none — FE only"]
New components needed: [LIST]
Existing components to reuse: [LIST]
```

## Step 2: TYPE DEFINITIONS
```
File: <frontend-folder>/src/core/types/[DOMAIN].ts

Add:
  - Request type: [TypeName]Request { ... }
  - Response type: [TypeName]Response { ... }
  - List request type (if paginated): [TypeName]ListRequest { page?, limit?, ... }

Verify: Fields match BE response (after snake→camel conversion)
```

## Step 3: SERVICE METHOD
```
File: <frontend-folder>/src/core/services/[DOMAIN]-service.ts

Add:
  - [methodName](params): Promise<Type> → http.[method]('/path', data)

Pattern:
  async getItems(params?: ListRequest): Promise<ApiResponse<Item[]>> {
    return http.get('/items', { params });
  }
```

## Step 4: REACT QUERY HOOK
```
File: <frontend-folder>/src/core/hooks/use-[DOMAIN].ts

Query hook:
  export function useItems(params?: ListRequest) {
    return useQuery({
      queryKey: ['items', params],
      queryFn: () => service.getItems(params),
    });
  }

Mutation hook:
  export function useCreateItem() {
    const queryClient = useQueryClient();
    return useMutation({
      mutationFn: (data: CreateRequest) => service.createItem(data),
      onSuccess: () => queryClient.invalidateQueries({ queryKey: ['items'] }),
    });
  }
```

## Step 5: COMPONENT (if new component needed)
```
File: <frontend-folder>/src/shared/components/[DOMAIN]/[component-name].tsx

- Props interface with proper types
- Use existing UI components from shared/components/ui/
- Handle loading/error/empty states
- Use useTranslations() for user-facing text
```

## Step 6: PAGE
```
File: <frontend-folder>/src/app/([ROUTE_GROUP])/[PATH]/page.tsx

- 'use client' directive
- Import hooks from step 4
- Import components from step 5
- Implement: loading → Skeleton, error → toast, data → render
- Handle pagination if list page
- Handle form submission if form page
```

## Step 7: VERIFY
```
- [ ] pnpm typecheck passes
- [ ] Page renders with loading state
- [ ] Page renders with data (test with seed user)
- [ ] Page renders with empty state
- [ ] Mutations work and cache invalidates
- [ ] Responsive layout (mobile + desktop)
- [ ] Dark mode works
```
