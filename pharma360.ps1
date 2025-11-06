Write-Host " Pharma360 PowerShell helper is ready!"
Write-Host "Type 'help' to see available commands."

while ($true) {
    $cmd = Read-Host "Pharma360>"
    switch ($cmd.ToLower()) {
        "help" {
            Write-Host ""
            Write-Host "Commands:" -ForegroundColor Cyan
            Write-Host " start-backend   - run backend"
            Write-Host " start-frontend  - run frontend"
            Write-Host " start-all       - run both"
            Write-Host " clear           - clear screen"
            Write-Host " exit            - quit"
            Write-Host ""
        }
        "start-backend" {
            Set-Location "C:\pharma360-core\backend"
            npm run start
            Set-Location "C:\pharma360-core"
        }
        "start-frontend" {
            Set-Location "C:\pharma360-core\frontend"
            npm run start
            Set-Location "C:\pharma360-core"
        }
        "start-all" {
            Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\pharma360-core\backend'; npm run start"
            Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\pharma360-core\frontend'; npm run start"
        }
        "clear" { Clear-Host }
        "exit" { break }
        default { Write-Host " Unknown command. Type 'help'." -ForegroundColor Yellow }
    }
}
