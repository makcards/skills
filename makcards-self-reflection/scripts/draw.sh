#!/usr/bin/env bash
#
# draw.sh — draw one card (or N) from makcards.online over REST, for
# agents that have a shell but no MCP client. Reads the API key from
# MAKCARDS_API_KEY and prints the drawn cards as pretty JSON.
#
# Usage:
#   export MAKCARDS_API_KEY=mk_live_xxxxxxxx
#   ./draw.sh                 # draw 1 card from any accessible deck
#   ./draw.sh 3               # draw 3 cards
#   ./draw.sh 1 <deck_id>     # draw 1 card from a specific deck
#
# Env:
#   MAKCARDS_API_KEY   required. Get it at app.makcards.online -> Profile -> API Key.
#   MAKCARDS_HOST      optional. Default https://app.makcards.online.

set -euo pipefail

HOST="${MAKCARDS_HOST:-https://app.makcards.online}"
COUNT="${1:-1}"
DECK_ID="${2:-}"

if [ -z "${MAKCARDS_API_KEY:-}" ]; then
  echo "MAKCARDS_API_KEY is not set. Get a key at app.makcards.online -> Profile -> API Key," >&2
  echo "then: export MAKCARDS_API_KEY=mk_live_xxxxxxxx" >&2
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is required for pretty output. Install jq, or call the endpoint with curl directly." >&2
  exit 1
fi

if [ -n "$DECK_ID" ]; then
  body=$(jq -n --argjson count "$COUNT" --arg deck "$DECK_ID" \
    '{scope:"deck", deck_id:$deck, count:$count, image_width:1024}')
else
  body=$(jq -n --argjson count "$COUNT" \
    '{scope:"any", count:$count, image_width:1024}')
fi

curl -sS -X POST "$HOST/api/v1/public/draw" \
  -H "Authorization: Bearer $MAKCARDS_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$body" \
| jq '{
    drawn: [ .drawn[]? | { deck_id, card_id, image_url, license } ],
    count: (.drawn | length)
  }'
