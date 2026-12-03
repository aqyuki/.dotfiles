#!/bin/bash
set -euo pipefail

if command -v agy &> /dev/null; then
  echo "antigravity is already installed."
  exit 0
fi

# Install antigravity
# ref: https://antigravity.google/download/
curl -fsSL https://antigravity.google/cli/install.sh | bash
