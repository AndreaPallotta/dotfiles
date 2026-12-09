# dotfiles

Personal EndeavourOS / Arch Linux development environment tailored for **C++**, **Rust**, **Linux kernel/toolchain development**, and general full-stack work.

## Stack
- **Terminal & Shell:** Ghostty, Zsh (+ autosuggestions, syntax highlighting), Starship, JetBrainsMono Nerd Font
- **Editor & Multiplexer:** Neovim (LazyVim with `clangd`, `rustaceanvim`, `cmake`, `dap`, `vim-tmux-navigator`), tmux (+ TPM, resurrect/continuum)
- **CLI & Git:** `ripgrep`, `fd`, `fzf`, `zoxide`, `bat`, `eza`, `btop`, `lazygit`, `git-delta`, `gh`
- **Toolchains & Lab:** `rustup`, `clang`/`llvm`/`lld`, `cmake`/`ninja`/`meson`, `gdb`/`lldb`, `bear`, `ccache`, `perf`, `qemu-base` + `virtme-ng` (`vng`), Docker, `mise` (`node`, `go`, `pixi`)
- **System Safety:** Btrfs snapshots with `snapper` + `snap-pac` + `btrfs-assistant`

## Fresh Install (EndeavourOS / Arch)

```bash
git clone git@github.com:<your-user>/dotfiles.git ~/dotfiles
~/dotfiles/bootstrap.sh
```

Or run individual stages independently:
- `~/dotfiles/scripts/setup-packages.sh` — install packages from `packages.txt`, enable Docker, set groups & Zsh
- `~/dotfiles/scripts/setup-rust.sh` — install Rust `stable`, `rust-analyzer`, `clippy`, `rustfmt`, `rust-src`
- `~/dotfiles/scripts/setup-tools.sh` — stow dotfiles, install `mise` tools, TPM plugins, and LazyVim plugins/parsers
- `~/dotfiles/scripts/setup-agy.sh` — install `uv` + `graphifyy`, Context7 MCP, `superpowers` plugin, and Graphify Antigravity skill
- `~/dotfiles/scripts/setup-kde.sh` — set Ghostty as KDE default terminal and bind `Meta+Return`
- `~/dotfiles/scripts/setup-snapshots.sh` — configure Snapper + `snap-pac` automatic Btrfs snapshots

## Managing Dotfiles with Stow

All configs are linked with `stow --no-folding` so runtime directories (`~/.config/tmux/plugins/`, `~/.config/git/local`) stay local and untracked.

Re-apply symlinks after adding new files:
```bash
stow --no-folding --restow -d ~/dotfiles -t ~ zsh ghostty starship git tmux mise nvim
```
