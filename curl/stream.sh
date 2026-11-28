#!/usr/bin/env bash
# Streaming chat completion (Server-Sent Events). Usage: bash curl/stream.sh "your prompt"
. "$(dirname "$0")/_common.sh"
PROMPT="${1:-Count from 1 to 5.}"
MODEL="$(pick_model)"
[ -n "$MODEL" ] || { echo "No model available for this key." >&2; exit 1; }
curl -sS -N "$BASE/chat/completions" \
  -H "Authorization: Bearer $RUNLODE_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"model\":\"$MODEL\",\"stream\":true,\"messages\":[{\"role\":\"user\",\"content\":\"$(json_escape "$PROMPT")\"}]}"
echo
