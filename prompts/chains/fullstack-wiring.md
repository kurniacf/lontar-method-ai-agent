# Chain: Fullstack Wiring (FE ↔ BE)

> Sequence: Verify BE → FE Type → FE Service → FE Hook → Wire Page → Test E2E

## Prerequisites
```
Read: ai-agent/context/api-map.md
Read: ai-agent/context/integration-status.md
Read: ai-agent/context/tech-stack.md
```

## Step 1: VERIFY BACKEND
```
Endpoint: [METHOD] /api/[PATH]
Auth: [public | auth | permission:NAME]

Test with curl:
  curl -X [METHOD] http://localhost:3000/api/[PATH] \
    -H "Authorization: Bearer [TOKEN]" \
    -H "Content-Type: application/json" \
    -d '[REQUEST_BODY]'

Capture response:
  {
    "success": true,
    "message": "...",
    "data": { ... },      ← note snake_case keys
    "meta": { ... }        ← pagination if list
  }
```

## Step 2: FE TYPE
```
File: <frontend-folder>/src/core/types/[DOMAIN].ts

Map BE response → FE type (snake_case → camelCase):
  BE: { "training_program_id": "..." }
  FE: { trainingProgramId: string }

Add/verify:
  - Response type
  - Request type (for mutations)
  - List request type (for paginated queries)
```

## Step 3: FE SERVICE
```
File: <frontend-folder>/src/core/services/[DOMAIN]-service.ts

Add method:
  async [methodName]([params]): Promise<ApiResponse<[Type]>> {
    return http.[method]('/[path]'[, data][, { params }]);
  }

Notes:
  - Path must match BE route exactly (no /api prefix — baseURL handles it)
  - Axios interceptor converts camelCase params → snake_case automatically
  - FormData for file uploads (set Content-Type implicitly)
```

## Step 4: FE HOOK
```
File: <frontend-folder>/src/core/hooks/use-[DOMAIN].ts

Query:
  export function use[Name]([params]) {
    return useQuery({
      queryKey: ['[resource]', [params]],
      queryFn: () => [service].[method]([params]),
      enabled: [condition if needed],
    });
  }

Mutation:
  export function use[Action][Name]() {
    const qc = useQueryClient();
    return useMutation({
      mutationFn: ([params]) => [service].[method]([params]),
      onSuccess: () => {
        qc.invalidateQueries({ queryKey: ['[resource]'] });
        toast.success('[Success message]');
      },
    });
  }
```

## Step 5: WIRE PAGE
```
File: <frontend-folder>/src/app/([GROUP])/[PATH]/page.tsx

Replace mock/static data:
  // BEFORE (mock):
  const data = mockTrainings;

  // AFTER (real API):
  const { data, isLoading, error } = use[Name](params);

Add states:
  if (isLoading) return <Skeleton />;
  if (error) { toast.error(error.message); return <EmptyState />; }
  if (!data?.data?.length) return <EmptyState message="No data" />;

Wire mutations:
  const mutation = use[Action][Name]();
  const handleAction = async (input) => {
    try {
      await mutation.mutateAsync(input);
    } catch (err) {
      toast.error(err?.response?.data?.message || 'Error');
    }
  };
```

## Step 6: TEST END-TO-END
```
1. Start BE: cd <backend-folder> && make dev
2. Start FE: cd <frontend-folder> && pnpm dev
3. Login as appropriate seed user
4. Navigate to page
5. Verify:
   - [ ] Data loads from API (check Network tab)
   - [ ] Loading state shown briefly
   - [ ] Data renders correctly
   - [ ] Create/update/delete works
   - [ ] Cache invalidates (list refreshes after mutation)
   - [ ] Error messages show on failure
   - [ ] Pagination works (if applicable)
   - [ ] Search/filter works (if applicable)
   - [ ] Mobile responsive
6. Update integration-status.md: change status to ✅
```
