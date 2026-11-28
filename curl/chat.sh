#!/usr/bin/env bash
# One chat completion. Usage: bash curl/chat.sh "your prompt"
. "$(dirname "$0")/_common.sh"
PROMPT="${1:-Explain proof-of-work in two sentences.}"
MODEL="$(pick_model)"
[ -n "$MODEL" ] || { echo "No model available for this key." >&2; exit 1; }
curl -sS "$BASE/chat/completions" \
  -H "Authorization: Bearer $RUNLODE_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"model\":\"$MODEL\",\"messages\":[{\"role\":\"user\",\"content\":\"$(json_escape "$PROMPT")\"}]}" \
  | pretty '{model, reply: .choices[0].message.content, usage}'
