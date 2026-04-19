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

:: Start ollama serve in a minimized window.
:: If it's already running, the new instance will exit on its own.
start "" /MIN ollama serve

:: Give it a moment to initialize
timeout /t 4 /nobreak >nul

:: Verify Ollama is responding
ollama list >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo   WARNING: Ollama may not be responding. Continuing anyway...
) else (
    echo   OK - Ollama service is running.
)

:: ─────────────────────────────────────────────
:: Step 3: Launch Open WebUI
:: ─────────────────────────────────────────────

echo.
echo [3/3] Launching Open WebUI...
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo   The interface will open in your browser shortly.
echo.
echo   If it doesn't, manually open:
echo       http://localhost:8080
echo.
echo   Press Ctrl+C to stop the server.
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

:: Auto-open the browser after a short delay (gives Open WebUI time to start)
start "" cmd /c "timeout /t 5 /nobreak >nul && start http://localhost:8080"

open-webui serve
