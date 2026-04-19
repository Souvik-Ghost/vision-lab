@echo off
title Local Offline AI Workstation
color 0B

echo.
echo ╔══════════════════════════════════════════════════════╗
echo ║                                                      ║
echo ║   Local Offline AI Workstation                       ║
echo ║   Gemma 4  -  Ollama  -  Open WebUI                 ║
echo ║                                                      ║
echo ╚══════════════════════════════════════════════════════╝
echo.

:: ─────────────────────────────────────────────
:: Step 1: Verify Ollama is available
:: ─────────────────────────────────────────────

echo [1/3] Checking Ollama...
where ollama >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo   ERROR: Ollama is not installed or not in PATH.
    echo   Please install Ollama from https://ollama.com/download
    echo.
    pause
    exit /b 1
)
echo   OK - Ollama found.

:: ─────────────────────────────────────────────
:: Step 2: Ensure Ollama service is running
:: ─────────────────────────────────────────────

echo.
echo [2/3] Starting Ollama service...

:: Try to start ollama serve in the background.
:: If it's already running, the command will fail silently which is fine.
start /B "" ollama serve >nul 2>&1

:: Give it a moment to start
timeout /t 3 /nobreak >nul

echo   OK - Ollama service started (or already running).

:: ─────────────────────────────────────────────
:: Step 3: Launch Open WebUI
:: ─────────────────────────────────────────────

echo.
echo [3/3] Launching Open WebUI...
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo   Open your browser and go to:
echo.
echo       http://localhost:8080
echo.
echo   Press Ctrl+C to stop the server.
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

open-webui serve
