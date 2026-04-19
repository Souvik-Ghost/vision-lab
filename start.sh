#!/bin/bash
# ─────────────────────────────────────────────
# Local Offline AI Workstation — Launcher (Linux/macOS)
# ─────────────────────────────────────────────

echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║                                                      ║"
echo "║   Local Offline AI Workstation                       ║"
echo "║   Gemma 4  -  Ollama  -  Open WebUI                 ║"
echo "║                                                      ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# ─────────────────────────────────────────────
# Step 1: Verify Ollama is available
# ─────────────────────────────────────────────

echo "[1/3] Checking Ollama..."
if ! command -v ollama &> /dev/null; then
    echo ""
    echo "  ERROR: Ollama is not installed or not in PATH."
    echo "  Please install Ollama from https://ollama.com/download"
    echo ""
    exit 1
fi
echo "  OK - Ollama found."

# ─────────────────────────────────────────────
# Step 2: Ensure Ollama service is running
# ─────────────────────────────────────────────

echo ""
echo "[2/3] Starting Ollama service..."

# Start ollama serve in the background if not already running
if ! pgrep -x "ollama" > /dev/null; then
    ollama serve &> /dev/null &
    sleep 3
    echo "  OK - Ollama service started."
else
    echo "  OK - Ollama service already running."
fi

# ─────────────────────────────────────────────
# Step 3: Launch Open WebUI
# ─────────────────────────────────────────────

echo ""
echo "[3/3] Launching Open WebUI..."
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  The interface will open in your browser shortly."
echo ""
echo "  If it doesn't, manually open:"
echo "      http://localhost:8080"
echo ""
echo "  Press Ctrl+C to stop the server."
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Auto-open browser after a delay
(sleep 5 && xdg-open http://localhost:8080 2>/dev/null || open http://localhost:8080 2>/dev/null) &

open-webui serve
