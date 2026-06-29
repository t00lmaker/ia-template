#!/usr/bin/env bash
# Roda todos os testes de integração em subdirectórios
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for suite in "$SCRIPT_DIR"/*/; do
  if [[ -f "$suite/run.sh" ]]; then
    echo "==> $(basename "$suite")"
    bash "$suite/run.sh"
  fi
done
