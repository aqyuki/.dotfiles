#!/bin/bash
set -euo pipefail

if command -v mise &> /dev/null; then
  echo "mise is already installed."
  exit 0
fi

# Install mise
# ref: https://mise.jdx.dev/installing-mise.html
curl -fsSL https://mise.run | MISE_INSTALL_PATH="$HOME/.local/bin/mise" sh
