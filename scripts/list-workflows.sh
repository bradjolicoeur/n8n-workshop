#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${N8N_BASE_URL:-http://localhost:5678}"
API_KEY="${N8N_API_KEY:-}"
HDR=()
if [[ -n "$API_KEY" ]]; then
  HDR=(-H "X-N8N-API-KEY: $API_KEY")
fi

curl -sS "${BASE_URL%/}/rest/workflows" "${HDR[@]}" | jq -r '.data[] | "\(.id)\t\(.name)"' || {
  echo "Failed to list workflows" >&2; exit 1; }
