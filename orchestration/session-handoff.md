# Session Handoff Template

> Transfer context from one Claude Code session to another.

## When to Use
- Switching from BE work to FE work
- Handing off to a second terminal
- Resuming work after a break
- Session context getting too large

## Handoff Template

Copy and paste this into the new session:

```markdown
## Handoff: [SESSION_NAME] → [NEW_SESSION]
Date: [DATE]

### What Was Done
- [COMPLETED_TASK_1]
- [COMPLETED_TASK_2]
- [COMPLETED_TASK_3]

### Current State
- Branch: [BRANCH_NAME]
- Last commit: [COMMIT_HASH or DESCRIPTION]
- Uncommitted changes: [YES/NO — describe if yes]

### What's Next
- [NEXT_TASK_1]
- [NEXT_TASK_2]

### Key Decisions Made
- [DECISION_1: why we chose X over Y]
- [DECISION_2: constraint that affects implementation]

### Files Modified (for awareness)
- [FILE_1] — [WHAT_CHANGED]
- [FILE_2] — [WHAT_CHANGED]

### Blockers / Gotchas
- [BLOCKER_1: e.g., "BE endpoint returns X but FE expects Y"]
- [GOTCHA_1: e.g., "Don't forget to run make swagger after handler changes"]

### Context Files to Load
- ai-agent/context/project-state.md
- ai-agent/context/[RELEVANT_CONTEXT].md
- [SPECIFIC_SOURCE_FILES_TO_READ]
```

## Example Handoff

```markdown
## Handoff: project-be-quiz → project-fe-quiz
Date: 2026-04-13

### What Was Done
- Created quiz_attempt and quiz_answer entities
- Created migration 018_create_quiz_tables
- Implemented QuizRepository (Create, Submit, GetResults)
- Implemented QuizUseCase (StartAttempt, SubmitAnswers, GetResults)
- Added 3 endpoints to route.go under /materials/:materialId/quiz/*
- Swagger docs generated

### Current State
- Branch: feature/quiz-system
- Last commit: "Add quiz submission and scoring backend"
- Uncommitted changes: NO

### What's Next
- Create FE types for QuizAttempt, QuizAnswer in training-management.ts
- Add service methods to training-service.ts
- Add React Query hooks to use-trainings.ts
- Wire /dashboard/checkpoint/[id] page to real API (currently uses mock)

### Key Decisions
- Quiz answers stored as separate rows (not JSONB) for analytics
- Passing grade is per-material (stored in material.content_json)
- Max attempts enforced in usecase layer

### Gotchas
- Quiz data is in material.content_json (QuizData format from types/quiz.ts)
- Endpoint returns score immediately on submit (synchronous)
- need to handle "attempt limit reached" error on FE
```
