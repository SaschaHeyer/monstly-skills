#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="${SCRIPT_DIR}/skills"
TARGET="${HOME}/.claude/skills"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --claude) TARGET="${HOME}/.claude/skills"; shift ;;
    --cursor) TARGET="${HOME}/.cursor/skills"; shift ;;
    --codex) TARGET="${HOME}/.codex/skills"; shift ;;
    --agents) TARGET="${HOME}/.agents/skills"; shift ;;
    --project) TARGET="$(pwd)/.claude/skills"; shift ;;
    --dir) TARGET="$2"; shift 2 ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

mkdir -p "${TARGET}"
for d in "${SKILLS_SRC}"/*/; do
  name="$(basename "${d}")"
  rm -rf "${TARGET:?}/${name}"
  cp -R "${d}" "${TARGET}/${name}"
  echo "Installed ${name} -> ${TARGET}/${name}"
done

echo ""
echo "Done! Connect the Monstly MCP server to use these skills with live data:"
echo "  claude mcp add --transport http monstly https://api.monstly.com/mcp"
echo "Portal & free trial: https://monstly.com"
