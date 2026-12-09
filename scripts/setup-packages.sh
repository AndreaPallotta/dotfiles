#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES_FILE="$DOTFILES_DIR/packages.txt"

mapfile -t PACKAGES < <(grep -Ev '^\s*(#|$)' "$PACKAGES_FILE")

echo "==> Installing ${#PACKAGES[@]} Arch/EndeavourOS packages via pacman..."
sudo pacman -Syu --needed "${PACKAGES[@]}"

if command -v yay >/dev/null 2>&1; then
  echo "==> Installing AUR packages via yay (localsend-bin)..."
  yay -S --needed localsend-bin
fi

echo "==> Enabling Docker service and configuring user groups (docker, kvm)..."
sudo systemctl enable --now docker
sudo usermod -aG docker,kvm "$USER"

CURRENT_SHELL="$(getent passwd "$USER" | cut -d: -f7)"
if [[ "$CURRENT_SHELL" != "/usr/bin/zsh" ]]; then
  echo "==> Setting login shell to /usr/bin/zsh..."
  chsh -s /usr/bin/zsh
fi

echo "==> System packages and services configured."
