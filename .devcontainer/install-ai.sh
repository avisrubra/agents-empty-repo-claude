#!/usr/bin/env bash
set -euo pipefail
# ========================================
# CLAUDE CODE
# ========================================

echo "Installing Claude Code..."

curl -fsSL https://claude.ai/install.sh | bash

echo "Verifying Claude installation..."

"$HOME/.local/bin/claude" --version

echo "AI tools installed successfully."
