#!/usr/bin/env bash
# LONTAR — publish helper
# Verifies the public repo is clean before push. Does NOT execute the push.

set -e

cd "$(dirname "$0")/.."

echo "→ Checking git status..."
if [[ -n "$(git status --porcelain)" ]]; then
  echo "✗ Working tree is dirty. Commit or stash first."
  exit 1
fi

echo "→ Scanning for private-project references..."
if rg -i "pelatihan cerdas|\bpci\b|training-be|training-fe|lsp-btc|binatekno|iimlab|segera diumumkan" . \
    --glob '!local/**' --glob '!scripts/**' --glob '!CHANGELOG.md' > /dev/null 2>&1; then
  echo "✗ Found private-project references outside local/. Review before publishing:"
  rg -i "pelatihan cerdas|\bpci\b|training-be|training-fe|lsp-btc|binatekno|iimlab|segera diumumkan" . \
    --glob '!local/**' --glob '!scripts/**' --glob '!CHANGELOG.md'
  exit 1
fi

echo "→ Verifying local/ is gitignored..."
if git check-ignore -q local/agents/some-fake.md 2>/dev/null; then
  echo "✓ local/ content correctly ignored."
else
  echo "⚠ local/ content might not be ignored correctly. Check .gitignore."
fi

echo ""
echo "✓ Pre-publish checks passed."
echo ""
echo "To publish, run:"
echo "  git push origin main"
