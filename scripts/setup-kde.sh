#!/usr/bin/env bash
set -euo pipefail

if ! command -v kwriteconfig6 >/dev/null 2>&1; then
  echo "==> KDE Plasma 6 (kwriteconfig6) not detected; skipping KDE polish."
  exit 0
fi

echo "==> Setting Ghostty as KDE Plasma default terminal..."
kwriteconfig6 --file kdeglobals --group General --key TerminalApplication ghostty
kwriteconfig6 --file kdeglobals --group General --key TerminalService com.mitchellh.ghostty.desktop

echo "==> Binding Meta+Return (and Ctrl+Alt+T) to launch Ghostty in KDE..."
kwriteconfig6 --file kglobalshortcutsrc --group services --group com.mitchellh.ghostty.desktop --key _launch $'Meta+Return\tCtrl+Alt+T'

if command -v kbuildsycoca6 >/dev/null 2>&1; then
  kbuildsycoca6 >/dev/null 2>&1 || true
fi

echo "==> KDE Plasma terminal & shortcut polish applied!"
