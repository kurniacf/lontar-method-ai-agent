# Hierarchical Thought Decomposition (HTD)

> Tree-structure decomposition where each level represents a different abstraction layer.

## When to Use
- Architecture decisions (top-down design)
- Feature planning across multiple layers
- Understanding how components connect

## Format
```
Level 0 (Goal):     What are we building?
Level 1 (System):   Which systems are involved?
Level 2 (Component): Which components in each system?
Level 3 (File):     Which files need changes?
Level 4 (Code):     What specific code changes?
```

## the target project Example: Quiz Backend System

```
L0: Quiz submission & scoring system
│
L1: ├── Database (new tables)
│   ├── API (new endpoints)
│   └── Business Logic (scoring engine)
│
L2: ├── Database
│   │   ├── quiz_attempts table
│   │   ├── quiz_answers table
│   │   └── migration file
│   ├── API
│   │   ├── POST /materials/:id/quiz/start
│   │   ├── POST /materials/:id/quiz/submit
│   │   └── GET /materials/:id/quiz/results
│   └── Business Logic
│       ├── Score calculation
│       ├── Passing grade check
│       └── Attempt limit enforcement
│
L3: ├── entity/quiz_attempt.go, entity/quiz_answer.go
│   ├── repository/quiz_repository.go
│   ├── usecase/quiz_usecase.go
│   ├── delivery/http/handler/training_handler.go (add methods)
│   ├── delivery/http/route/route.go (add routes)
│   └── migrations/018_create_quiz_tables.up.sql
│
L4: [Specific code for each file]
```

## vs CoT
CoT = sequential steps. HTD = parallel layers. Use HTD when different parts can be developed independently.
