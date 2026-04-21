# LONTAR — publish helper (PowerShell variant)
# Verifies the public repo is clean before push. Does NOT execute the push.

$ErrorActionPreference = "Stop"

Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "-> Checking git status..."
$status = git status --porcelain
if ($status) {
    Write-Host "X Working tree is dirty. Commit or stash first." -ForegroundColor Red
    exit 1
}

Write-Host "-> Scanning for private-project references..."
$pattern = "pelatihan cerdas|\bpci\b|training-be|training-fe|lsp-btc|binatekno|iimlab|segera diumumkan"
$hits = rg -i $pattern . --glob '!local/**' --glob '!scripts/**' --glob '!CHANGELOG.md' 2>$null
if ($hits) {
    Write-Host "X Found private-project references outside local/. Review before publishing:" -ForegroundColor Red
    Write-Host $hits
    exit 1
}

Write-Host "-> Verifying local/ is gitignored..."
git check-ignore -q local/agents/some-fake.md 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "OK local/ content correctly ignored."
} else {
    Write-Host "! local/ content might not be ignored correctly. Check .gitignore." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "OK Pre-publish checks passed." -ForegroundColor Green
Write-Host ""
Write-Host "To publish, run:"
Write-Host "  git push origin main"
