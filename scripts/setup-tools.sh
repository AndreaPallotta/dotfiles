#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STOW_PACKAGES=(zsh ghostty starship git tmux mise nvim zathura zed)

echo "==> Stowing dotfiles into $HOME..."
mkdir -p \
  "$HOME/.config/ghostty" \
  "$HOME/.config/git" \
  "$HOME/.config/mise" \
  "$HOME/.config/nvim" \
  "$HOME/.config/tmux" \
  "$HOME/.config/zathura" \
  "$HOME/.config/zed"

stow --no-folding --restow -d "$DOTFILES_DIR" -t "$HOME" "${STOW_PACKAGES[@]}"

echo "==> Installing global runtimes from ~/.config/mise/config.toml..."
mise install

echo "==> Installing Tmux Plugin Manager (TPM) and tmux plugins..."
TPM_DIR="$HOME/.config/tmux/plugins/tpm"
if [[ ! -d "$TPM_DIR" ]]; then
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
fi
"$TPM_DIR/bin/install_plugins"

echo "==> Syncing LazyVim plugins and Tree-sitter parsers headlessly..."
nvim --headless "+Lazy! sync" +qa
nvim --headless \
  -c 'lua local ok, ts = pcall(require, "nvim-treesitter"); if ok and ts.install then ts.install({"c","cpp","rust","cmake","toml","json","markdown","bash","lua"}):wait(120000) end' \
  -c 'qa'

echo "==> Waiting for Mason packages (codelldb, cmakelang, etc.) to finish installing..."
nvim --headless \
  -c 'lua vim.wait(120000, function() local mr = require("mason-registry"); for _, p in ipairs(mr.get_all_packages()) do if p:is_installing() then return false end end; return true end, 500)' \
  -c 'qa'

echo "==> Dotfiles, mise, tmux, and LazyVim setup complete!"
