# Context Window Simulation (CWS)

> Manage large context efficiently by loading only what's needed and summarizing the rest.

## When to Use
- Working with many files simultaneously
- Large refactoring across the codebase
- When context window is getting full
- Session handoffs

## Format
```
CONTEXT BUDGET:
- Available: ~200K tokens
- Reserved for output: ~50K tokens
- Available for input: ~150K tokens

LOAD STRATEGY:
- MUST READ (critical): [files that must be read in full]
- SCAN ONLY (reference): [files to grep/skim, not read fully]
- SKIP (derived): [files whose content can be inferred]
- SUMMARIZE (compress): [files to read then summarize]
```

## the target project Example: Refactoring Auth System

```
MUST READ (full content):
- authSlice.ts (500 lines, core auth logic)
- auth-service.ts (200 lines, API calls)
- client.ts (300 lines, interceptors)
- token-storage.ts (100 lines, persistence)
Total: ~1100 lines, ~5K tokens

SCAN ONLY (grep for patterns):
- middleware.ts (just check role_level logic)
- auth-initializer.tsx (just check init flow)
Total: ~200 lines scanned, ~1K tokens

SKIP (inferred from authSlice):
- All page components that import auth selectors
- Redux store/index.ts (just imports authSlice)

SUMMARIZE (read then compress):
- KNOWLEDGE.md auth section → "JWT 15m/7d, OAuth Google+GitHub, OTP email verify, 4 roles"
Total: ~100 tokens

NET CONTEXT: ~6K tokens instead of ~30K if reading everything
```

## Principles
1. **Load on demand**: Don't read a file until you need it
2. **Summarize after read**: After reading a large file, capture the key info and let the full content scroll away
3. **Use ai-agent/context/ files**: They're pre-compressed — use them instead of raw KNOWLEDGE files
4. **Grep before read**: Use grep to find the exact section, then read only that section with offset/limit
