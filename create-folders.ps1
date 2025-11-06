# create-folders.ps1
# Script to create all required folders for Pharma360 project
# Run this from PowerShell as Administrator if needed.
# Usage: Right-click -> Run with PowerShell OR
# .\create-folders.ps1

$base = "C:\pharma360-core"

$folders = @(
    "$base\frontend\public\assets\logo",
    "$base\frontend\src\component",
    "$base\frontend\src\components",
    "$base\frontend\src\assets",
    "$base\frontend\src\styles",
    "$base\backend\routes",
    "$base\backend\models",
    "$base\backend\config",
    "$base\backend\controllers",
    "$base\shared\logs"
)

Write-Host "Creating folders for Pharma360..." -ForegroundColor Cyan

foreach ($f in $folders) {
    try {
        New-Item -ItemType Directory -Path $f -Force | Out-Null
        Write-Host "Created or exists: $f" -ForegroundColor Green
    } catch {
        Write-Host "Failed to create: $f" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Yellow
    }
}

Write-Host "Done. All folders created (or already existed)." -ForegroundColor Cyan
