# Shared setup for the curl examples. Loads ../.env when present.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$here/../.env" ]; then set -a; . "$here/../.env"; set +a; fi
: "${RUNLODE_KEY:?Set RUNLODE_KEY in .env (create one at https://runlode.xyz/app?view=keys)}"
BASE="${RUNLODE_BASE_URL:-https://api.runlode.xyz/v1}"
pretty() { if command -v jq >/dev/null 2>&1; then jq "$@"; else cat; fi; }
pick_model() {
  if [ -n "${RUNLODE_MODEL:-}" ]; then echo "$RUNLODE_MODEL"; return; fi
  curl -sS "$BASE/models" -H "Authorization: Bearer $RUNLODE_KEY" \
    | sed -n 's/.*"id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1
}
json_escape() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' | awk 'BEGIN{ORS="\\n"}{print}' | sed 's/\\n$//'; }
