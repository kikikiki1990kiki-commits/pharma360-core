# --- Pharma360 Helper Script ---

function Set-ProjectDir {
    Set-Location "C:\pharma360-core"
    Write-Host "ðŸ“‚ Vous Ãªtes dans C:\pharma360-core"
}

function Start-Server {
    Write-Host "ðŸš€ DÃ©marrage du serveur..."
    Start-Process -NoNewWindow -FilePath "npm" -ArgumentList "start" -WorkingDirectory "C:\pharma360-core"
}

function Run-Migrations {
    Write-Host "âš™ï¸ ExÃ©cution des migrations..."
    Set-Location "C:\pharma360-core"
    npm run migrate
}

function Get-Scans {
    param([int]$Limit = 10)
    Invoke-RestMethod -Uri "http://localhost:3000/api/scans?limit=$Limit" -Method Get
}

function Upload-Scan {
    param([string]$FilePath, [int]$UserId = 1)
    $url = "http://localhost:3000/api/scans"
    $form = @{ file = Get-Item $FilePath; created_by = $UserId }
    Invoke-RestMethod -Uri $url -Method Post -Form $form -ContentType "multipart/form-data"
}

function Send-Dev-CommandToChatGPT {
    param([string]$Prompt)
    $key = $env:OPENAI_API_KEY
    $uri = "https://api.openai.com/v1/chat/completions"
    $headers = @{
        "Authorization" = "Bearer $key"
        "Content-Type"  = "application/json"
    }
    $body = @{
        model = "gpt-5"
        messages = @(@{ role = "user"; content = $Prompt })
        temperature = 0.3
    } | ConvertTo-Json -Depth 5

    $response = Invoke-RestMethod -Uri $uri -Method Post -Headers $headers -Body $body
    $response.choices[0].message.content
}

