# Chain of Thought (CoT)

> Step-by-step reasoning to solve problems sequentially.

## When to Use
- Sequential tasks with clear order (API endpoint → handler → test)
- Debugging (trace data flow step by step)
- Any task where skipping steps causes errors

## Format
```
Think through this step by step:
1. First, [identify the current state]
2. Then, [determine what needs to change]
3. Next, [implement the change]
4. Finally, [verify the result]
```

## the target project Example: Adding a new field to User entity

```
Step 1: Add field to entity (<backend-folder>/internal/entity/user.go)
Step 2: Create migration (make migrate-create NAME=add_user_field)
Step 3: Update repository queries if needed
Step 4: Update usecase logic
Step 5: Update handler request/response DTOs (internal/model/)
Step 6: Update Swagger annotations
Step 7: Run make swagger && make migrate-up
Step 8: Update FE type (core/types/user-management.ts)
Step 9: Update FE service method if needed
Step 10: Update FE component that displays the field
```

## Anti-pattern
Don't use CoT for tasks that are inherently parallel or where steps are independent — use HTD instead.
