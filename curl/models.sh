#!/usr/bin/env bash
# List the models this key can use.
. "$(dirname "$0")/_common.sh"
curl -sS "$BASE/models" -H "Authorization: Bearer $RUNLODE_KEY" | pretty .
