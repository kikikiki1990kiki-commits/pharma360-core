# Pharma360 PowerShell Helper (stable version)

$PROJECT_PATH = "C:\pharma360-core"
$BACKEND_PATH = "$PROJECT_PATH\backend"
$FRONTEND_PATH = "$PROJECT_PATH\frontend"

Write-Host "✅ Pharma360 PowerShell helper is ready!"
Write-Host "Type 'help' to see available commands."
Write-Host ""

function Show-Help {
    Write-Host ""
    Write-Host "🩺 Pharma360 Commands:" -ForegroundColor Cyan
    Write-Host "──────────────────────────────"
    Write-Host "نبدأ نخدم في Pharma360  -> entrer dans le dossier"
    Write-Host "start-backend           -> démarrer le backend"
    Write-Host "start-frontend          -> démarrer le frontend"
    Write-Host "start-all               -> tout démarrer"
    Write-Host "npm-install             -> installer dépendances"
    Write-Host "clear                   -> effacer l’écran"
    Write-Host "exit                    -> quitter"
    Write-Host "──────────────────────────────"
    Write-Host ""
}

function Start-Backend {
    if (Test-Path $BACKEND_PATH) {
        Push-Location $BACKEND_PATH
        Write-Host "🚀 Démarrage du backend..."
        npm run start
        Pop-Location
    } else {
        Write-Host "❌ Dossier backend introuvable."
    }
}

function Start-Frontend {
    if (Test-Path $FRONTEND_PATH) {
        Push-Location $FRONTEND_PATH
        Write-Host "🚀 Démarrage du frontend..."
        npm run start
        Pop-Location
    } else {
        Write-Host "❌ Dossier frontend introuvable."
    }
}

function Start-All {
    Write-Host "⚙️ Lancement du backend et du frontend..."
    Start-Backend
    Start-Frontend
}

function Npm-Install {
    Write-Host "📦 Installation des dépendances..."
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
    Write-Host "✅ npm install terminé."
}

# Main interactive loop
while ($true) {
    $cmd = Read-Host "Pharma360>"
    switch ($cmd.ToLower()) {
        "help" { Show-Help }
        "نبدأ نخدم في pharma360" { Set-Location $PROJECT_PATH; Write-Host "📂 Entré dans le projet." }
        "start-backend" { Start-Backend }
        "start-frontend" { Start-Frontend }
        "start-all" { Start-All }
        "npm-install" { Npm-Install }
        "clear" { Clear-Host }
        "exit" { break }
        default { Write-Host "❓ Commande inconnue. Tape 'help'." -ForegroundColor Yellow }
    }
}

