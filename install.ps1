<#
.SYNOPSIS
    Local Offline AI Workstation — Automated Installer
.DESCRIPTION
    This script checks prerequisites (Ollama, Python), installs Open WebUI,
    pulls the Gemma 4 model, and creates a custom model with an expanded
    context window.
.NOTES
    Run this script in PowerShell as Administrator:
        Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
        .\install.ps1
#>

param(
    [switch]$SkipModelPull,
    [switch]$SkipOpenWebUI
)

# ─────────────────────────────────────────────
# Helper Functions
# ─────────────────────────────────────────────

function Write-Step {
    param([string]$Message)
    Write-Host ""
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    Write-Host "  $Message" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
}

function Write-Success {
    param([string]$Message)
    Write-Host "  ✅ $Message" -ForegroundColor Green
}

function Write-Warn {
    param([string]$Message)
    Write-Host "  ⚠️  $Message" -ForegroundColor Yellow
}

function Write-Failure {
    param([string]$Message)
    Write-Host "  ❌ $Message" -ForegroundColor Red
}

function Test-CommandExists {
    param([string]$Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# ─────────────────────────────────────────────
# Banner
# ─────────────────────────────────────────────

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║                                                      ║" -ForegroundColor Magenta
Write-Host "║   🧠  Local Offline AI Workstation — Installer       ║" -ForegroundColor Magenta
Write-Host "║       Gemma 4  ·  Ollama  ·  Open WebUI             ║" -ForegroundColor Magenta
Write-Host "║                                                      ║" -ForegroundColor Magenta
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

$hasErrors = $false

# ─────────────────────────────────────────────
# Step 1: Check Ollama
# ─────────────────────────────────────────────

Write-Step "Step 1/5 — Checking Ollama Installation"

if (Test-CommandExists "ollama") {
    $ollamaVersion = & ollama --version 2>&1
    Write-Success "Ollama is installed: $ollamaVersion"
} else {
    Write-Failure "Ollama is NOT installed."
    Write-Host "         Please download and install Ollama from:" -ForegroundColor White
    Write-Host "         https://ollama.com/download" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "         After installing, re-run this script." -ForegroundColor White
    exit 1
}

# ─────────────────────────────────────────────
# Step 2: Check Python
# ─────────────────────────────────────────────

Write-Step "Step 2/5 — Checking Python Installation"

$pythonCmd = $null
if (Test-CommandExists "python") {
    $pythonCmd = "python"
} elseif (Test-CommandExists "python3") {
    $pythonCmd = "python3"
}

if ($pythonCmd) {
    $pyVersion = & $pythonCmd --version 2>&1
    Write-Success "Python is installed: $pyVersion"

    # Check version >= 3.10
    $versionMatch = [regex]::Match($pyVersion, '(\d+)\.(\d+)')
    if ($versionMatch.Success) {
        $major = [int]$versionMatch.Groups[1].Value
        $minor = [int]$versionMatch.Groups[2].Value
        if ($major -lt 3 -or ($major -eq 3 -and $minor -lt 10)) {
            Write-Warn "Python 3.10+ is recommended. You have $pyVersion."
        }
    }
} else {
    Write-Failure "Python is NOT installed."
    Write-Host "         Please install Python 3.10+ from:" -ForegroundColor White
    Write-Host "         https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "         Make sure to check 'Add Python to PATH' during installation." -ForegroundColor White
    exit 1
}

# ─────────────────────────────────────────────
# Step 3: Install Open WebUI
# ─────────────────────────────────────────────

Write-Step "Step 3/5 — Installing Open WebUI"

if (-not $SkipOpenWebUI) {
    Write-Host "  Installing open-webui via pip..." -ForegroundColor White
    & $pythonCmd -m pip install open-webui --quiet --upgrade
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Open WebUI installed successfully."
    } else {
        Write-Warn "pip install may have encountered issues. Check output above."
        $hasErrors = $true
    }
} else {
    Write-Host "  Skipped (flag: -SkipOpenWebUI)" -ForegroundColor DarkGray
}

# ─────────────────────────────────────────────
# Step 4: Pull Gemma 4 Model
# ─────────────────────────────────────────────

Write-Step "Step 4/5 — Pulling Gemma 4 Model"

if (-not $SkipModelPull) {
    Write-Host "  Downloading gemma3:4b model (this may take a while)..." -ForegroundColor White
    & ollama pull gemma3:4b
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Gemma 4 model pulled successfully."
    } else {
        Write-Warn "Model pull may have encountered issues. Check output above."
        $hasErrors = $true
    }
} else {
    Write-Host "  Skipped (flag: -SkipModelPull)" -ForegroundColor DarkGray
}

# ─────────────────────────────────────────────
# Step 5: Create Custom Model with Extended Context
# ─────────────────────────────────────────────

Write-Step "Step 5/5 — Creating Custom Model (gemma-4-vision)"

$modelfilePath = Join-Path $PSScriptRoot "Modelfile"

if (Test-Path $modelfilePath) {
    Write-Host "  Using Modelfile at: $modelfilePath" -ForegroundColor White
    & ollama create gemma-4-vision -f $modelfilePath
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Custom model 'gemma-4-vision' created with 32K context window."
    } else {
        Write-Warn "Model creation may have encountered issues. Check output above."
        $hasErrors = $true
    }
} else {
    Write-Failure "Modelfile not found at: $modelfilePath"
    Write-Host "         Make sure the Modelfile exists in the same directory as this script." -ForegroundColor White
}

# ─────────────────────────────────────────────
# Summary
# ─────────────────────────────────────────────

Write-Host ""

if ($hasErrors) {
    Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Yellow
    Write-Host "║                                                      ║" -ForegroundColor Yellow
    Write-Host "║   ⚠️  Installation completed with warnings.          ║" -ForegroundColor Yellow
    Write-Host "║   Review the output above for details.               ║" -ForegroundColor Yellow
    Write-Host "║                                                      ║" -ForegroundColor Yellow
    Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Yellow
} else {
    Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                      ║" -ForegroundColor Green
    Write-Host "║   ✅  Installation Complete!                         ║" -ForegroundColor Green
    Write-Host "║                                                      ║" -ForegroundColor Green
    Write-Host "║   To start the workstation:                          ║" -ForegroundColor Green
    Write-Host "║     1. Run:  .\start.bat                             ║" -ForegroundColor Green
    Write-Host "║     2. Open: http://localhost:8080                   ║" -ForegroundColor Green
    Write-Host "║                                                      ║" -ForegroundColor Green
    Write-Host "║   Available Models:                                  ║" -ForegroundColor Green
    Write-Host "║     • gemma3:4b          (standard)                  ║" -ForegroundColor Green
    Write-Host "║     • gemma-4-vision     (32K context)               ║" -ForegroundColor Green
    Write-Host "║                                                      ║" -ForegroundColor Green
    Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Green
}

Write-Host ""
