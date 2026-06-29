#!/usr/bin/env bash
# Testes de integração da API
set -euo pipefail

API_URL="${API_URL:-http://localhost:8080}"

echo "→ health check: $API_URL"
# TODO: implementar quando API estiver pronta
# response=$(curl -sf "$API_URL/health")
# echo "$response" | grep -q '"status":"ok"' || (echo "FALHOU" && exit 1)
echo "TODO: implementar testes de integração da API"
