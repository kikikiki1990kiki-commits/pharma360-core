# Pharma360 simple PowerShell helper
# version: clean-safe

$PROJECT_PATH = "C:\pharma360-core"
$BACKEND_PATH = "$PROJECT_PATH\backend"
$FRONTEND_PATH = "$PROJECT_PATH\frontend"

Write-Host "--------------------------------------"
Write-Host "✅ Pharma360 PowerShell helper is ready!"
Write-Host "Type 'help' to see available commands."
Write-Host "--------------------------------------"

function Show-Help {
    Write-Host ""
    Write-Host "Available commands:" -ForegroundColor Cyan
    Write-Host " help                -> show this help"
    Write-Host " start-backend       -> start backend"
    Write-Host " start-frontend      -> start frontend"
    Write-Host " start-all           -> start backend and frontend"
    Write-Host " npm-install         -> install npm packages"
    Write-Host " clear               -> clear screen"
    Write-Host " exit                -> quit"
    Write-Host ""
}

function Start-Backend {
    if (Test-Path $BACKEND_PATH) {
        Push-Location $BACKEND_PATH
        Write-Host "🚀 Starting backend..."
        npm run start
        Pop-Location
    } else {
        Write-Host "❌ Backend folder not found!"
    }
}

function Start-Frontend {
    if (Test-Path $FRONTEND_PATH) {
        Push-Location $FRONTEND_PATH
        Write-Host "🚀 Starting frontend..."
        npm run start
        Pop-Location
    } else {
        Write-Host "❌ Frontend folder not found!"
    }
}

function Start-All {
    Write-Host "⚙️ Starting backend then frontend..."
    Start-Backend
    Start-Frontend
}

function Npm-Install {
    Write-Host "📦 Installing dependencies..."
    if (Test-Path $BACKEND_PATH) {
        Push-Location $BACKEND_PATH
        npm install
        Pop-Location
    }
    if (Test-Path $FRONTEND_PATH) {
        Push-Location $FRONTEND_PATH
        npm install
        Pop-Location
    }
    Write-Host "✅ npm install finished."
}

# Main loop
while ($true) {
    $cmd = Read-Host "Pharma360>"
    switch ($cmd.ToLower()) {
        "help" { Show-Help }
        "start-backend" { Start-Backend }
        "start-frontend" { Start-Frontend }
        "start-all" { Start-All }
        "npm-install" { Npm-Install }
        "clear" { Clear-Host }
        "exit" { break }
        default { Write-Host "❓ Unknown command. Type 'help'." -ForegroundColor Yellow }
    }
}
