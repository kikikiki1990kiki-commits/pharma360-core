<#
Start-Pharma360.ps1
Usage: From PowerShell run: .\Start-Pharma360.ps1
#>

param(
    [string]$ProjectRoot = "C:\pharma360-core",
    [string]$BackendPath = "$ProjectRoot",
    [string]$FrontendPath = "$ProjectRoot\frontend",
    [int]$FrontendPort = 3000,   # أو 4000 حسب مشروعك
    [switch]$OpenBrowser
)

function Write-Log {
    param($msg, $level="INFO")
    $time = (Get-Date).ToString("HH:mm:ss")
    Write-Host "[$time] [$level] $msg"
}

function Ensure-Path {
    param($p)
    if (-not (Test-Path $p)) {
        throw "Path not found: $p"
    }
    return $true
}

function Run-CmdInNewWindow {
    param(
        [string]$cmdLine,
        [string]$title = "pharma360",
        [switch]$keepOpen
    )
    # build arguments for cmd.exe
    if ($keepOpen) {
        $arg = "/k $cmdLine"
    } else {
        $arg = "/c $cmdLine"
    }

    Write-Log "Starting new cmd window: $arg"
    Start-Process -FilePath "cmd.exe" -ArgumentList $arg -WindowStyle Normal
}

function Start-Backend {
    param($path)
    Write-Log "Starting backend in: $path"
    Ensure-Path $path

    # Install deps then start (using cmd.exe to avoid PowerShell npm wrapper issues)
    $cmd = "cd /d `"$path`" && npm install && npm start"
    Run-CmdInNewWindow -cmdLine $cmd -title "Pharma360 - Backend" -keepOpen:$false
}

function Start-Frontend {
    param($path, $port)
    Write-Log "Starting frontend in: $path (PORT=$port)"
    if (-not (Test-Path $path)) {
        Write-Log "Frontend path not found: $path - skipping frontend" "WARN"
        return
    }

    # Use cmd syntax to set PORT and run start
    # Use double quotes around env var assignment for cmd safety
    $cmd = "cd /d `"$path`" && npm install && set `"PORT=$port`" && npm start"
    Run-CmdInNewWindow -cmdLine $cmd -title "Pharma360 - Frontend" -keepOpen:$false

    if ($OpenBrowser) {
        Start-Sleep -Seconds 3
        $url = "http://localhost:$port"
        Write-Log "Opening browser to $url"
        Start-Process $url
    }
}

try {
    Write-Log "Start-Pharma360: project root = $ProjectRoot"

    Ensure-Path $ProjectRoot

    # start backend and frontend in parallel (each in own window)
    Start-Backend -path $BackendPath
    Start-Sleep -Seconds 1
    Start-Frontend -path $FrontendPath -port $FrontendPort

    Write-Log "Done — backend and frontend launched. Check the new windows for output." "OK"
    if (-not $OpenBrowser) {
        Write-Log "If frontend doesn't open automatically, browse to http://localhost:$FrontendPort" "INFO"
    }
}
catch {
    Write-Log "Error: $($_.Exception.Message)" "ERROR"
    throw
}
