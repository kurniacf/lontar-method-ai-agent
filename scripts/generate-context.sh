#!/bin/bash
# generate-context.sh — Generate project-state.md from codebase
# Usage: bash ai-agent/scripts/generate-context.sh

set -e

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OUT="$ROOT/ai-agent/context/project-state.md"

echo "# Project State — Generic Monorepo" > "$OUT"
echo "" >> "$OUT"
echo "> Auto-generated: $(date '+%Y-%m-%d %H:%M')" >> "$OUT"
echo "" >> "$OUT"

# Git status
echo "## Git Status" >> "$OUT"
echo '```' >> "$OUT"
cd "$ROOT"
git branch --show-current 2>/dev/null >> "$OUT" || echo "(not a git repo)" >> "$OUT"
git log --oneline -5 2>/dev/null >> "$OUT" || true
echo '```' >> "$OUT"
echo "" >> "$OUT"

# Backend entity count
echo "## Backend Entities" >> "$OUT"
BE_ENTITIES=$(find "$ROOT/<backend-folder>/internal/entity" -name "*.go" 2>/dev/null | wc -l | tr -d ' ')
echo "Entity files: $BE_ENTITIES" >> "$OUT"
echo '```' >> "$OUT"
ls -1 "$ROOT/<backend-folder>/internal/entity/"*.go 2>/dev/null | xargs -I{} basename {} .go | sort >> "$OUT" || echo "none found" >> "$OUT"
echo '```' >> "$OUT"
echo "" >> "$OUT"

# Backend migration count
echo "## Migrations" >> "$OUT"
MIG_COUNT=$(find "$ROOT/<backend-folder>/migrations" -name "*.up.sql" 2>/dev/null | wc -l | tr -d ' ')
echo "Migration count: $MIG_COUNT" >> "$OUT"
echo '```' >> "$OUT"
ls -1 "$ROOT/<backend-folder>/migrations/"*.up.sql 2>/dev/null | xargs -I{} basename {} | sort >> "$OUT" || echo "none found" >> "$OUT"
echo '```' >> "$OUT"
echo "" >> "$OUT"

# Backend routes (count endpoints)
echo "## Backend Routes" >> "$OUT"
if [ -f "$ROOT/<backend-folder>/internal/delivery/http/route/route.go" ]; then
    ROUTE_COUNT=$(grep -cE '(GET|POST|PUT|DELETE|PATCH)\(' "$ROOT/<backend-folder>/internal/delivery/http/route/route.go" 2>/dev/null || echo 0)
    echo "Registered routes: $ROUTE_COUNT" >> "$OUT"
else
    echo "Route file not found" >> "$OUT"
fi
echo "" >> "$OUT"

# Frontend pages count
echo "## Frontend Pages" >> "$OUT"
FE_PAGES=$(find "$ROOT/<frontend-folder>/src/app" -name "page.tsx" 2>/dev/null | wc -l | tr -d ' ')
echo "Page count: $FE_PAGES" >> "$OUT"
echo "" >> "$OUT"

# Frontend services (method count)
echo "## Frontend Services" >> "$OUT"
for svc in auth-service user-service training-service marketplace-service; do
    SVC_FILE="$ROOT/<frontend-folder>/src/core/services/$svc.ts"
    if [ -f "$SVC_FILE" ]; then
        METHODS=$(grep -c "async " "$SVC_FILE" 2>/dev/null || echo 0)
        echo "- $svc: $METHODS methods" >> "$OUT"
    fi
done
echo "" >> "$OUT"

# Frontend hooks (hook count)
echo "## Frontend Hooks" >> "$OUT"
for hook in use-users use-trainings use-marketplace; do
    HOOK_FILE="$ROOT/<frontend-folder>/src/core/hooks/$hook.ts"
    if [ -f "$HOOK_FILE" ]; then
        HOOKS=$(grep -c "^export function" "$HOOK_FILE" 2>/dev/null || echo 0)
        echo "- $hook: $HOOKS hooks" >> "$OUT"
    fi
done
echo "" >> "$OUT"

# Docker services
echo "## Docker Services" >> "$OUT"
if [ -f "$ROOT/<backend-folder>/docker-compose.yml" ]; then
    grep "container_name:" "$ROOT/<backend-folder>/docker-compose.yml" 2>/dev/null | sed 's/.*: /- /' >> "$OUT" || true
fi
echo "" >> "$OUT"

echo "Done! Output: $OUT"
