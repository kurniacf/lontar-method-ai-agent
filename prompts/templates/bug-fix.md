# Template: Bug Fix

## BDI Frame

### Beliefs
```
Read: ai-agent/context/project-state.md
Read: ai-agent/context/tech-stack.md
```

### Desires
```
Fix: [BUG_DESCRIPTION]
Reported in: [FE | BE | BOTH]
Severity: [critical | high | medium | low]
```

### Intentions
```
Technique: CoT (trace) + MCP (verify fix)
```

---

## Prompt Template

```
## Bug Report
Description: [WHAT_HAPPENS]
Expected: [WHAT_SHOULD_HAPPEN]
Steps to reproduce: [STEPS]
Affected: [PAGE/ENDPOINT]

## Diagnosis (CoT — trace step by step)

Step 1: REPRODUCE
  - [How to trigger the bug]

Step 2: LOCATE
  - FE file: [FILE_PATH:LINE]
  - BE file: [FILE_PATH:LINE]
  - Which layer? [entity | repo | usecase | handler | service | hook | component]

Step 3: ROOT CAUSE
  - [Why does the bug happen? What assumption is wrong?]

Step 4: FIX PLAN
  - File: [FILE_PATH]
  - Change: [SPECIFIC_CHANGE]
  - Why this fixes it: [EXPLANATION]

## Verification (MCP — before implementing)

ASSUMPTION CHECK:
  - Is this really the root cause, or just a symptom?
  - Could there be multiple causes?

SIDE EFFECT CHECK:
  - What else uses this code? (grep for function name)
  - Could the fix break anything else?

EDGE CASE CHECK:
  - Does the fix handle null/undefined?
  - Does the fix handle concurrent requests?
  - Does the fix handle empty state?
```

## Verification Checklist

- [ ] Bug reproduced before fix
- [ ] Root cause identified (not just symptom fixed)
- [ ] Fix tested — bug no longer occurs
- [ ] No regression — related features still work
- [ ] Error handling is appropriate (not swallowed)
- [ ] GORM gotcha: if updating boolean to false, used `map[string]interface{}` not struct
- [ ] FE: if fixing API response handling, checked snake→camel conversion
