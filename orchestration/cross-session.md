# Cross-Session Coordination

> How to coordinate multiple Claude Code terminals working on the same monorepo.

## Session Roles

| Role | Terminal | Owns | Example Tasks |
|------|----------|------|---------------|
| **BE Dev** | Terminal A | `<backend-folder>/**` | API endpoints, migrations, handlers |
| **FE Dev** | Terminal B | `<frontend-folder>/**` | Pages, components, hooks, services |
| **Shared** | Either (not both) | Root files, `ai-agent/` | KNOWLEDGE.md, context updates |

## Communication Protocol

### Before Starting Parallel Work
1. Both terminals read `ai-agent/context/project-state.md`
2. Agree on scope: "I handle BE, you handle FE"
3. Identify shared boundaries: API contracts (endpoint + request/response format)
4. Define contract first, implement separately

### During Parallel Work
- **Never edit the same file** from two terminals
- **BE terminal**: creates endpoints, tells FE terminal the contract
- **FE terminal**: creates types/services based on contract, uses mock until BE is ready
- **Coordination file**: use `ai-agent/context/integration-status.md` as shared state

### After Parallel Work
1. BE terminal: verify endpoints work via Swagger
2. FE terminal: swap mock data for real API calls
3. Either terminal: update `ai-agent/context/integration-status.md`
4. Either terminal: update `ai-agent/context/project-state.md`

## Contract-First Development

When BE and FE develop in parallel, define the contract first:

```
Endpoint: POST /api/[path]
Auth: RequireAuth + RequirePermission("[perm]")
Request:
  { "field_name": "type", ... }      ← snake_case (BE native)
Response:
  { "success": true, "data": { ... } }

FE equivalent (after auto-conversion):
  Request: { fieldName: "type", ... } ← camelCase
  Response: { success: true, data: { ... } }
```

## Session Naming Convention

Name your sessions for clarity:
- `project-be-[feature]` — e.g., `project-be-quiz-system`
- `project-fe-[feature]` — e.g., `project-fe-quiz-player`
- `project-full-[feature]` — e.g., `project-full-certificates`
