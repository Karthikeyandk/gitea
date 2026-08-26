#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo "       Gitea Local Setup"
echo "======================================"

echo ""
echo "[INFO] Checking required tools..."

REQUIRED_TOOLS=("git" "go" "node" "pnpm" "make")

for tool in "${REQUIRED_TOOLS[@]}"; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "[ERROR] $tool is not installed or not available in PATH."
        exit 1
    fi

    echo "[OK] $tool found"
done

echo ""
echo "[INFO] Checking dependency versions..."

echo "Git:   $(git --version)"
echo "Go:    $(go version)"
echo "Node:  $(node --version)"
echo "pnpm:  $(pnpm --version)"
echo "Make:  $(make --version | head -n 1)"

echo ""
echo "[INFO] Checking Gitea project directory..."

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$PROJECT_DIR/go.mod" ]]; then
    echo "[ERROR] go.mod not found."
    echo "[ERROR] Please run this script from the Gitea project directory."
    exit 1
fi

if [[ ! -f "$PROJECT_DIR/Makefile" ]]; then
    echo "[ERROR] Makefile not found."
    echo "[ERROR] Please run this script from the Gitea project directory."
    exit 1
fi

echo "[OK] Gitea project directory verified."

cd "$PROJECT_DIR"

echo ""
echo "[INFO] Building Gitea from source..."

if ! make build; then
    echo "[ERROR] Gitea build failed."
    exit 1
fi

echo "[OK] Gitea build completed."

GITEA_BINARY="$PROJECT_DIR/gitea.exe"

echo ""
echo "[INFO] Checking Gitea binary..."

if [[ ! -f "$GITEA_BINARY" ]]; then
    echo "[ERROR] gitea.exe was not created."
    exit 1
fi

echo "[OK] Gitea binary found."

echo ""
echo "[INFO] Checking port 3000..."

if netstat -ano 2>/dev/null | grep -E '[:.]3000[[:space:]].*LISTENING' >/dev/null 2>&1; then
    echo "[ERROR] Port 3000 is already in use."
    echo "[ERROR] Stop the process using port 3000 and try again."
    exit 1
fi

echo "[OK] Port 3000 is available."

echo ""
echo "[INFO] Starting Gitea..."
echo "[INFO] Local URL: http://localhost:3000"
echo ""

"$GITEA_BINARY" web