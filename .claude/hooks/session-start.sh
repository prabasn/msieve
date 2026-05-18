#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install GMP development headers required to build msieve
apt-get install -y libgmp-dev

# Build msieve for x86_64 with generic optimization flags
cd "${CLAUDE_PROJECT_DIR:-.}"
make x86_64 OPT_FLAGS="-O2 -DNDEBUG"
