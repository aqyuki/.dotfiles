#!/bin/bash
set -euo pipefail

if command -v claude &> /dev/null; then
  echo "claude is already installed."
  exit 0
fi

# Install Claude
# ref: https://code.claude.com/docs/ja/quickstart
curl -fsSL https://claude.ai/install.sh | bash
