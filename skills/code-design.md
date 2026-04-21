# Skill — Code Design (SOLID + project idioms)

## Go (backend)

### Clean Architecture layering (enforced)

```
handler → usecase → repository / gateway → entity
```

- **Never** import between layers except downward. Handler never instantiates a repo.
- Repositories return **domain entities**, not DTOs. Usecase maps entity ↔ DTO.
- Entities hold **behaviour** (methods like `IsBanned()`, `RecordLogin()`) — not just data.

### Go idioms we keep

- `context.Context` is **always** the first parameter.
- Errors return as the **last** value. Wrap with `fmt.Errorf("…: %w", err)` on cross-boundary.
- No `init()` functions except in `cmd/*`.
- No global mutable state except the IoC container (build once in `main.go`).
- `interface` declared near the consumer, not near the implementation (ports-and-adapters).
- Prefer `map[string]interface{}` for GORM partial updates (see `rules/backend.md`).
- Dependency injection via struct fields + constructor; no service locator.

### SOLID applied

- **SRP** — one usecase = one domain. Certificate logic lives in `certificate_usecase.go`, not bolted into `training_usecase.go`.
- **OCP** — new payment providers implement `PaymentGateway` interface; don't edit `OrderUseCase.Checkout` to add a provider.
- **LSP** — repositories conform to `BaseRepository[T]`; concrete repos widen methods but never narrow behaviour.
- **ISP** — gateway interfaces are small (CreateTransaction/CheckStatus/HandleCallback), not god-interfaces.
- **DIP** — usecase depends on repository **interface**, not `*gorm.DB` directly. Same for gateways.

## TypeScript (frontend)

### Layering

```
page/component → hook (TanStack) → service (Axios) → API
               → Redux slice (auth/settings only)
```

- Pages never call services directly — always through hooks. Exception: thunks.
- Hook name = `use<Domain><Action>` (`useCreateUser`, `useAdminClasses`).
- Mutations return `{ mutate, mutateAsync, isPending }`. Use `mutateAsync` + try/catch for inline error handling.

### TS idioms

- **No `any`** in shipped code. Use `unknown` + narrowing or a proper type.
- Types colocated with domain (`src/core/types/<domain>.ts`).
- Zod schemas live next to the page/component that uses them unless shared (then `types/`).
- Never export default from feature files — named exports only.
- No `require()`; ES modules only.
- Avoid re-exports through barrel files outside `src/shared/components/ui/index.ts`.

### React idioms

- Server Components by default; add `'use client'` only when you need state/effects/browser APIs.
- `memo()` only after profiling, not pre-emptively.
- Lift state up to the nearest common ancestor — prefer URL state (query params) for filters on list pages.
- Extract components at ~100 lines or when testing becomes awkward.

## Common anti-patterns

| Anti-pattern | Fix |
|--------------|-----|
| "Util" / "helpers" dumping ground | Move to the specific domain folder |
| Cross-layer imports (handler → GORM) | Go through usecase + repo |
| `interface{}` / `any` everywhere | Use generics or explicit types |
| Silent zero-value GORM updates | Use `UpdateFields(ctx, id, map)` |
| Manual snake/camel conversion | Rely on Axios interceptor |
| `Button asChild` + `Link` | Use `LinkButton` |

## When to apply

Every non-trivial code change (> 10 lines or new file). Pair with `skills/refactor-safely.md` when touching existing code.
