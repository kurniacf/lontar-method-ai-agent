# Template: Code Review

## BDI Frame

### Beliefs
```
Read: ai-agent/context/tech-stack.md
```

### Desires
```
Review: [FILE_PATHS or git diff]
Focus: [correctness | security | performance | style | all]
```

### Intentions
```
Technique: MCP (self-evaluate) + M-CoT (cross-layer if fullstack)
```

---

## Prompt Template

```
## Review Scope
Files: [FILE_PATHS]
PR/Change description: [WHAT_CHANGED_AND_WHY]

## Review Checklist (MCP framework)

### Correctness
- [ ] Logic matches requirements
- [ ] Edge cases handled (null, empty, zero-value)
- [ ] Error paths handled properly
- [ ] GORM: partial update uses map, not struct (zero-value issue)
- [ ] FE: API response types match BE response after snake→camel

### Security
- [ ] No SQL injection (GORM parameterized queries only)
- [ ] No XSS (FE: sanitized content rendering)
- [ ] Auth middleware on protected routes
- [ ] RBAC permissions checked where needed
- [ ] No secrets in code or logs
- [ ] File uploads validated (size, type)

### Performance
- [ ] No N+1 queries (use Preload/Joins in GORM)
- [ ] Redis caching for frequent reads
- [ ] React Query caching configured properly
- [ ] No unnecessary re-renders (memo, useMemo where beneficial)
- [ ] Large lists paginated

### Consistency
- [ ] Follows Clean Architecture (entity → repo → usecase → handler)
- [ ] Follows existing naming conventions
- [ ] Error responses match project format (ApiResponse)
- [ ] FE follows service → hook → page pattern
- [ ] Uses existing UI components (not custom implementations)
- [ ] i18n for user-facing text

### Testing
- [ ] Happy path tested
- [ ] Error path tested
- [ ] Edge cases tested
```

## Output Format

```
### Summary
[1-2 sentence overview]

### Issues Found
1. **[SEVERITY]** [FILE:LINE] — [DESCRIPTION]
   Fix: [SUGGESTION]

### Suggestions (non-blocking)
1. [FILE:LINE] — [SUGGESTION]

### Approved / Needs Changes
[VERDICT]
```
