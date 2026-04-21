#!/bin/bash
# token-estimate.sh — Estimate token count for file(s) or folder
# Usage: bash ai-agent/scripts/token-estimate.sh [FILE_OR_FOLDER]
# Token estimate: ~1 token per 4 characters (rough approximation)

set -e

TARGET="${1:-.}"

if [ ! -e "$TARGET" ]; then
    echo "Error: $TARGET does not exist"
    exit 1
fi

echo "============================="
echo "Token Estimate"
echo "============================="
echo "Target: $TARGET"
echo ""

if [ -f "$TARGET" ]; then
    # Single file
    CHARS=$(wc -c < "$TARGET" | tr -d ' ')
    LINES=$(wc -l < "$TARGET" | tr -d ' ')
    TOKENS=$((CHARS / 4))
    echo "File: $TARGET"
    echo "Lines: $LINES"
    echo "Characters: $CHARS"
    echo "Estimated tokens: ~$TOKENS"
elif [ -d "$TARGET" ]; then
    # Directory
    echo "| File | Lines | Chars | ~Tokens |"
    echo "|------|-------|-------|---------|"

    TOTAL_CHARS=0
    TOTAL_LINES=0
    TOTAL_FILES=0

    # Process each file
    find "$TARGET" -type f \( -name "*.go" -o -name "*.ts" -o -name "*.tsx" -o -name "*.md" -o -name "*.sql" -o -name "*.json" -o -name "*.yaml" -o -name "*.yml" \) | sort | while read -r file; do
        CHARS=$(wc -c < "$file" | tr -d ' ')
        LINES=$(wc -l < "$file" | tr -d ' ')
        TOKENS=$((CHARS / 4))
        REL_PATH="${file#$TARGET/}"
        if [ -z "$REL_PATH" ]; then
            REL_PATH="$file"
        fi
        echo "| $REL_PATH | $LINES | $CHARS | $TOKENS |"
    done

    echo ""
    echo "## Summary"

    # Calculate totals
    TOTAL_CHARS=$(find "$TARGET" -type f \( -name "*.go" -o -name "*.ts" -o -name "*.tsx" -o -name "*.md" -o -name "*.sql" \) -exec cat {} + 2>/dev/null | wc -c | tr -d ' ')
    TOTAL_LINES=$(find "$TARGET" -type f \( -name "*.go" -o -name "*.ts" -o -name "*.tsx" -o -name "*.md" -o -name "*.sql" \) -exec cat {} + 2>/dev/null | wc -l | tr -d ' ')
    TOTAL_FILES=$(find "$TARGET" -type f \( -name "*.go" -o -name "*.ts" -o -name "*.tsx" -o -name "*.md" -o -name "*.sql" \) | wc -l | tr -d ' ')
    TOTAL_TOKENS=$((TOTAL_CHARS / 4))

    echo "Files: $TOTAL_FILES"
    echo "Total lines: $TOTAL_LINES"
    echo "Total characters: $TOTAL_CHARS"
    echo "Estimated tokens: ~$TOTAL_TOKENS"
    echo ""
    echo "Context window budget:"
    echo "  Opus (1M): $(( TOTAL_TOKENS * 100 / 1000000 ))% used"
    echo "  Sonnet (200K): $(( TOTAL_TOKENS * 100 / 200000 ))% used"
fi
