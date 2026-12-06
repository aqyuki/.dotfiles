#!/bin/bash
set -euo pipefail

if command -v codex &> /dev/null; then
  echo "codex is already installed."
  exit 0
fi

# Install Codex
# ref: https://learn.chatgpt.com/ja-JP/docs/codex/cli
curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=true sh
codex completion fish > $XDG_CONFIG_HOME/fish/completions/codex.fish
