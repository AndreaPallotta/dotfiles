#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing uv (via pixi) and graphifyy CLI..."
pixi global install uv

if uv tool list | grep -q '^graphifyy '; then
  uv tool upgrade graphifyy
else
  uv tool install --python 3.13 graphifyy
fi

if ! command -v agy >/dev/null 2>&1; then
  echo "==> Antigravity CLI (agy) not found on PATH; skipping MCP/plugin setup."
  echo "    Install agy first, then re-run: ~/dotfiles/scripts/setup-agy.sh"
  exit 0
fi

echo "==> Configuring Context7 MCP server..."
agy mcp add context7 https://mcp.context7.com/mcp

if command -v nightwatch >/dev/null 2>&1; then
  echo "==> Configuring Nightwatch MCP server..."
  agy mcp add nightwatch "$(command -v nightwatch)" mcp
fi

echo "==> Installing obra/superpowers plugin..."
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
git clone --depth 1 https://github.com/obra/superpowers.git "$TMP_DIR/superpowers"
agy plugin install "$TMP_DIR/superpowers"

echo "==> Installing Graphify global skill for Antigravity..."
(cd "$TMP_DIR" && graphify install --platform antigravity)

echo "==> Antigravity CLI setup complete!"
