#!/bin/bash
# ============================================================================
# OpenJarvis One-Run Startup Script — fully local, no tunnel
# ============================================================================
# Starts: Ollama + Jarvis API Server + Jarvis Dashboard GUI + Voice System
# Access: http://127.0.0.1:5182 (Dashboard) | http://127.0.0.1:8000 (API)

export PATH="$HOME/.local/bin:$PATH"
export NIM_API_KEY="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"
REPO="/home/hunterx/OpenJarvis"

# --- 1. Kill any existing processes ---
echo ">>> Stopping existing Jarvis/Ollama processes..."
pkill -f "jarvis serve" 2>/dev/null
pkill -f "jarvis gui" 2>/dev/null
pkill -f "ollama serve" 2>/dev/null
sleep 3

# --- 2. Start Ollama (local model inference) ---
echo ">>> Starting Ollama (port 11434)..."
nohup ollama serve > /tmp/opencode/ollama.log 2>&1 &
sleep 2

# --- 3. Start Jarvis API Server (port 8000) ---
echo ">>> Starting Jarvis API Server (port 8000)..."
cd "$REPO"
source .venv/bin/activate
nohup jarvis serve --host 127.0.0.1 --port 8000 > /tmp/opencode/jarvis-serve.log 2>&1 &
sleep 8

# --- 4. Start Jarvis Dashboard GUI (port 5182) ---
echo ">>> Starting Jarvis Dashboard (port 5182)..."
nohup jarvis gui --no-browser --frontend-port 5182 > /tmp/opencode/jarvis-gui.log 2>&1 &
sleep 10

# --- 5. Verify all services ---
echo ""
echo ">>> Verifying all services..."
echo ""
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check Ollama
if curl -s --max-time 3 http://127.0.0.1:11434/api/tags > /dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Ollama${NC}          → http://127.0.0.1:11434"
else
    echo -e "  ${YELLOW}⚠️  Ollama${NC}          → starting... (check again in 5s)"
fi

# Check API Server
if curl -s --max-time 3 http://127.0.0.1:8000/health > /dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Jarvis API${NC}      → http://127.0.0.1:8000"
else
    echo -e "  ${YELLOW}⚠️  Jarvis API${NC}      → starting... (check /tmp/opencode/jarvis-serve.log)"
fi

# Check GUI
if curl -s --max-time 3 http://127.0.0.1:5182/ > /dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Jarvis Dashboard${NC} → http://127.0.0.1:5182"
else
    echo -e "  ${YELLOW}⚠️  Jarvis Dashboard${NC} → starting... (check /tmp/opencode/jarvis-gui.log)"
fi

echo ""
echo ">>> Services started. Waiting for readiness..."
sleep 5
echo ""
echo "=============================================================="
echo ""
# Final check
API_HEALTH=$(curl -s --max-time 5 http://127.0.0.1:8000/health 2>&1)
GUI_STATUS=$(curl -s --max-time 5 http://127.0.0.1:5182/ 2>&1 | head -c 20)
STT_HEALTH=$(curl -s --max-time 5 http://127.0.0.1:8000/v1/speech/health 2>&1)
TTS_HEALTH=$(curl -s --max-time 5 http://127.0.0.1:8000/v1/speech/tts/health 2>&1)

if [ "$API_HEALTH" = '{"status":"ok"}' ]; then
    echo -e "${GREEN}╔══════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║      ✅ JARVIS IS FULLY RUNNING (LOCAL)     ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "  Dashboard :  ${GREEN}http://127.0.0.1:5182${NC}"
    echo -e "  API       :  ${GREEN}http://127.0.0.1:8000${NC}"
    echo -e "  STT (mic) :  ${GREEN}$STT_HEALTH${NC}"
    echo -e "  TTS (voice): ${GREEN}$TTS_HEALTH${NC}"
    echo ""
    echo "  Open http://127.0.0.1:5182 in your browser"
    echo "  Click the page first to unlock audio/microphone"
    echo ""
    echo "=============================================================="
else
    echo -e "${YELLOW}⚠️  Some services may still be starting. Check logs:${NC}"
    echo "  API:  tail -20 /tmp/opencode/jarvis-serve.log"
    echo "  GUI:  tail -20 /tmp/opencode/jarvis-gui.log"
    echo "  Ollama: tail -20 /tmp/opencode/ollama.log"
    echo ""
    echo "  Dashboard : http://127.0.0.1:5182"
    echo "  API       : http://127.0.0.1:8000"
fi