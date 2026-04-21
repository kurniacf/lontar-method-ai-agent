#!/bin/bash
# check-integration.sh — Compare FE services vs BE endpoints
# Usage: bash ai-agent/scripts/check-integration.sh

set -e

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BE_ROUTES="$ROOT/<backend-folder>/internal/delivery/http/route/route.go"
FE_SERVICES="$ROOT/<frontend-folder>/src/core/services"

echo "============================="
echo "FE ↔ BE Integration Check"
echo "============================="
echo ""

# Extract BE endpoints
echo "## Backend Endpoints (from route.go)"
echo ""
if [ -f "$BE_ROUTES" ]; then
    BE_COUNT=$(grep -cE '\.(GET|POST|PUT|DELETE|PATCH)\(' "$BE_ROUTES" 2>/dev/null || echo 0)
    echo "Total registered routes: $BE_COUNT"
    echo ""
    echo "Routes by method:"
    for method in GET POST PUT DELETE PATCH; do
        COUNT=$(grep -c "\.$method(" "$BE_ROUTES" 2>/dev/null || echo 0)
        echo "  $method: $COUNT"
    done
else
    echo "ERROR: route.go not found at $BE_ROUTES"
fi

echo ""
echo "## Frontend Service Methods"
echo ""

# Extract FE service methods
TOTAL_FE=0
for svc_file in "$FE_SERVICES"/*.ts; do
    if [ -f "$svc_file" ]; then
        SVC_NAME=$(basename "$svc_file" .ts)
        METHODS=$(grep -c "async " "$svc_file" 2>/dev/null || echo 0)
        TOTAL_FE=$((TOTAL_FE + METHODS))
        echo "  $SVC_NAME: $METHODS methods"
    fi
done
echo ""
echo "Total FE service methods: $TOTAL_FE"

echo ""
echo "## FE API Paths Referenced"
echo ""

# Extract URL paths from FE services
for svc_file in "$FE_SERVICES"/*.ts; do
    if [ -f "$svc_file" ]; then
        SVC_NAME=$(basename "$svc_file" .ts)
        echo "--- $SVC_NAME ---"
        grep -oE "(http\.(get|post|put|patch|delete)|axios\.(get|post|put|patch|delete))\(['\`]([^'\`]+)" "$svc_file" 2>/dev/null | \
            sed "s/.*['\`]/  /" | sort -u || echo "  (no paths found)"
        echo ""
    fi
done

echo ""
echo "## Pages Using Mock Data"
echo ""

# Find pages importing from mock
grep -rl "from.*@/data/mock" "$ROOT/<frontend-folder>/src/app/" 2>/dev/null | \
    sed "s|$ROOT/<frontend-folder>/src/app/||" | sort || echo "  (none found)"

echo ""
echo "## Pages Using Real API (React Query hooks)"
echo ""

# Find pages importing hooks
grep -rl "from.*@/core/hooks" "$ROOT/<frontend-folder>/src/app/" 2>/dev/null | \
    sed "s|$ROOT/<frontend-folder>/src/app/||" | sort || echo "  (none found)"

echo ""
echo "============================="
echo "Check complete."
