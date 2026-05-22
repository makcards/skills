#!/usr/bin/env bash
#
# setup-check.sh — report which makcards card sources this client can see.
# Run this when a session cannot draw a card and you want to know why.
#
# It checks two channels:
#   1. REST  — the MAKCARDS_API_KEY env var.
#   2. MCP   — common MCP client config files that mention a makcards server.
#
# It does not make any network calls and does not print the key itself.

set -euo pipefail

found_rest=0
found_mcp=0

echo "makcards card-source check"
echo "=========================="
echo

# --- Channel 1: REST API key ---
if [ -n "${MAKCARDS_API_KEY:-}" ]; then
  key="${MAKCARDS_API_KEY}"
  masked="${key:0:8}…${key: -2}"
  echo "[ok]   REST: MAKCARDS_API_KEY is set ($masked)."
  echo "       Draw with: ./draw.sh"
  found_rest=1
else
  echo "[ ]    REST: MAKCARDS_API_KEY is not set."
  echo "       Set it: export MAKCARDS_API_KEY=mk_live_xxxxxxxx"
  echo "       Get a key at app.makcards.online -> Profile -> API Key."
fi
echo

# --- Channel 2: MCP config files ---
mcp_candidates=(
  "$HOME/Library/Application Support/Claude/claude_desktop_config.json"   # Claude Desktop (macOS)
  "$HOME/.config/Claude/claude_desktop_config.json"                       # Claude Desktop (Linux)
  "$HOME/.cursor/mcp.json"                                                # Cursor
  "$HOME/.codeium/windsurf/mcp_config.json"                               # Windsurf
  "$PWD/.mcp.json"                                                        # project-local
  "$PWD/mcp_servers.json"                                                 # generic
)

for f in "${mcp_candidates[@]}"; do
  if [ -f "$f" ] && grep -qiE "makcards|@maccards/mcp|mcp\.makcards" "$f" 2>/dev/null; then
    echo "[ok]   MCP: makcards server referenced in:"
    echo "       $f"
    found_mcp=1
  fi
done

if [ "$found_mcp" -eq 0 ]; then
  echo "[ ]    MCP: no makcards server found in known config files."
  echo "       Add the hosted server https://mcp.makcards.online/v1"
  echo "       or run the local one: npx -y @maccards/mcp"
  echo "       Setup per client: https://makcards.online/for-ai/"
fi
echo

# --- Verdict ---
if [ "$found_rest" -eq 1 ] || [ "$found_mcp" -eq 1 ]; then
  echo "Result: at least one card source is available. You can draw a card."
  exit 0
else
  echo "Result: no card source found. Connect MCP or set MAKCARDS_API_KEY first."
  echo "Details: https://makcards.online/for-ai/"
  exit 1
fi
