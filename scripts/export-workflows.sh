#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${N8N_BASE_URL:-http://localhost:5678}"
OUT_DIR="workflows/exported"
API_KEY="${N8N_API_KEY:-}"
HDR=()
if [[ -n "$API_KEY" ]]; then
  HDR=(-H "X-N8N-API-KEY: $API_KEY")
fi

mkdir -p "$OUT_DIR"

list=$(curl -sS "${BASE_URL%/}/rest/workflows" "${HDR[@]}")
count=$(echo "$list" | jq '.data | length')
echo "Found $count workflows"

echo "$list" | jq -c '.data[]' | while read -r wf; do
  id=$(echo "$wf" | jq -r '.id')
  name=$(echo "$wf" | jq -r '.name' | tr ' ' '_' | tr -cd '[:alnum:]_-')
  echo "Exporting $id $name"
  curl -sS "${BASE_URL%/}/rest/workflows/$id" "${HDR[@]}" | jq 'del(.id, .createdAt, .updatedAt, .versionId)' > "$OUT_DIR/${id}_${name}.json"
 done

echo "Done. Files in $OUT_DIR"
