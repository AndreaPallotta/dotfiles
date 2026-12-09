#!/usr/bin/env bash
set -euo pipefail

echo "==> Initializing Rust stable toolchain and components..."
rustup default stable
rustup component add rust-analyzer clippy rustfmt rust-src

echo "==> Linking rust-analyzer proxy into ~/.local/bin..."
mkdir -p "$HOME/.local/bin"
ln -sf /usr/bin/rustup "$HOME/.local/bin/rust-analyzer"

echo "==> Rust setup complete: $(rustc --version) | $("$HOME/.local/bin/rust-analyzer" --version)"
