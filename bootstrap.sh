#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "============================================================"
echo "  EndeavourOS / Arch Linux Dev Environment Bootstrap"
echo "============================================================"
echo

"$DOTFILES_DIR/scripts/setup-packages.sh"
"$DOTFILES_DIR/scripts/setup-rust.sh"
"$DOTFILES_DIR/scripts/setup-tools.sh"
"$DOTFILES_DIR/scripts/setup-agy.sh"
"$DOTFILES_DIR/scripts/setup-kde.sh"

read -r -p "Configure automatic Btrfs Snapper snapshots for / now? [Y/n] " REPLY
if [[ -z "${REPLY:-}" || "$REPLY" =~ ^[Yy]$ ]]; then
  "$DOTFILES_DIR/scripts/setup-snapshots.sh"
fi

echo
echo "============================================================"
echo "  Bootstrap complete!"
echo "============================================================"
echo "Next manual steps on a fresh machine:"
echo "  1. Log out and back in (applies Zsh default shell + docker/kvm groups)."
echo "  2. Set your local Git identity (kept out of dotfiles repo):"
echo '       git config --file ~/.config/git/local user.name "Your Name"'
echo '       git config --file ~/.config/git/local user.email "you@example.com"'
echo "  3. Generate SSH key & authenticate GitHub CLI:"
echo '       ssh-keygen -t ed25519 -C "you@example.com"'
echo "       gh auth login"
