#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <workflow-json-file>" >&2
  exit 1
fi
FILE="$1"
if [[ ! -f "$FILE" ]]; then
  echo "File not found: $FILE" >&2
  exit 1
fi

BASE_URL="${N8N_BASE_URL:-http://localhost:5678}"
API_KEY="${N8N_API_KEY:-}"
HDR=(-H 'Content-Type: application/json')
if [[ -n "$API_KEY" ]]; then
  HDR+=( -H "X-N8N-API-KEY: $API_KEY" )
fi

tmp=$(mktemp)
# Remove id/version/time fields so a new workflow is created
jq 'del(.id, .createdAt, .updatedAt, .versionId)' "$FILE" > "$tmp"

resp=$(curl -sS -X POST "${BASE_URL%/}/rest/workflows" "${HDR[@]}" -d @"$tmp")
rm -f "$tmp"

if echo "$resp" | jq -e '.id' >/dev/null 2>&1; then
  id=$(echo "$resp" | jq -r '.id')
  name=$(echo "$resp" | jq -r '.name')
  echo "Imported workflow '$name' with id $id"
else
  echo "Failed to import workflow:" >&2
  echo "$resp" >&2
  exit 1
fi
