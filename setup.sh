#!/bin/bash
set -e

echo "========================================================"
echo "      PentAGI One-Command Setup & Launcher (Linux/Mac)"
echo "========================================================"
echo ""

# 1. Check Docker
if ! command -v docker &> /dev/null; then
    echo "[ERROR] Docker is not installed or not in PATH!"
    exit 1
fi

# 2. Check Docker daemon
if ! docker info &> /dev/null; then
    echo "[ERROR] Docker daemon is not running! Please start Docker first."
    exit 1
fi

echo "[OK] Docker is running."

# 3. Create .env if missing
if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        echo "[INFO] Creating .env from .env.example..."
        cp .env.example .env
    else
        echo "[ERROR] Neither .env nor .env.example found!"
        exit 1
    fi
fi

# 4. Prompt for Gemini key if empty
CURRENT_KEY=$(grep '^GEMINI_API_KEY=' .env | cut -d '=' -f2-)
if [ -z "$CURRENT_KEY" ]; then
    echo ""
    read -p "[PROMPT] Enter your Gemini API key (or press Enter to skip): " USER_KEY
    if [ -n "$USER_KEY" ]; then
        sed -i.bak "s/^GEMINI_API_KEY=.*/GEMINI_API_KEY=$USER_KEY/" .env && rm -f .env.bak
        echo "[OK] GEMINI_API_KEY saved!"
    fi
fi

# 5. Launch
echo ""
echo "[INFO] Starting PentAGI containers..."
docker compose up -d

echo ""
echo "========================================================"
echo "[SUCCESS] PentAGI is now running!"
echo ""
echo "Open in browser: https://localhost:8443"
echo "Default Login:   admin@pentagi.com"
echo "Default Pass:    admin"
echo "========================================================"
