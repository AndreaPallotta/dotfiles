# Dev Environment Cheatsheet (LazyVim + tmux + C++/Rust/Linux)

## 1. Daily Flow
```bash
ta                  # Attach or start tmux session "main"
vi .                # Open LazyVim in current directory
agyt                # Open Antigravity CLI in a side-by-side tmux pane
lg / ld             # LazyGit / LazyDocker
```

---

## 2. tmux (Prefix: `Ctrl+a`)

| Keys | Action |
| :--- | :--- |
| `Ctrl+a` `+` | Split pane side-by-side (current dir) |
| `Ctrl+a` `-` | Split pane top/bottom (current dir) |
| `Ctrl+a` `z` | Toggle pane fullscreen / zoom |
| `Ctrl+a` `x` | Prompt to close active pane |
| `Ctrl+h/j/k/l` | Move between tmux panes **and** Neovim splits |
| `Ctrl+a` `H/J/K/L` | Resize active pane |
| `Ctrl+a` `c` | New window |
| `Ctrl+a` `1..9` | Switch to window N |
| `Ctrl+a` `d` | Detach session (keeps running in background) |
| `Ctrl+a` `[` | Enter vi copy mode (`v` select, `y` copy to Wayland clipboard, `q` exit) |
| `Ctrl+a` `r` | Reload `tmux.conf` |

---

## 3. Vim Core Motions (Run `nvim +Tutor` for a 15-min interactive drill)

| Keys | Action |
| :--- | :--- |
| `i` / `a` / `o` | Insert before cursor / after cursor / new line below |
| `Esc` | Return to Normal mode |
| `h` `j` `k` `l` | Left / Down / Up / Right |
| `w` / `b` / `e` | Next word / Previous word / End of word |
| `0` / `^` / `$` | Start of line / First non-blank / End of line |
| `gg` / `G` | Top of file / Bottom of file |
| `Ctrl+d` / `Ctrl+u` | Half-page down / up |
| `/pattern` (`n` / `N`) | Search forward (next / previous match) |
| `u` / `Ctrl+r` | Undo / Redo |
| `dd` / `yy` / `p` | Delete line / Yank (copy) line / Paste |
| `ciw` / `ci"` / `ci(` | Change inside word / quotes / parentheses |
| `di{` / `ya(` | Delete inside `{}` / Yank around `()` |
| `.` | Repeat last edit |

---

## 4. LazyVim Essentials (Leader: `Space`)

> Tip: Press `Space` and pause to open the interactive **which-key** menu.

### Files & Search
| Keys | Action |
| :--- | :--- |
| `Space ff` | Find files (`fd`) |
| `Space sg` | Live grep across project (`ripgrep`) |
| `Space fb` | Switch open buffers |
| `Space e` | Toggle file explorer |
| `Shift+h` / `Shift+l` | Previous / next buffer tab |
| `Space bd` | Close current buffer |

### Code Navigation & LSP (`clangd` / `rust-analyzer`)
| Keys | Action |
| :--- | :--- |
| `gd` | Go to definition |
| `gr` | Show all references |
| `gI` | Go to implementation |
| `K` | Hover documentation / type info |
| `Space cr` | Rename symbol across project |
| `Space ca` | Code actions (imports, quick fixes, refactor) |
| `Space cf` | Format file |
| `]d` / `[d` | Next / previous diagnostic (error/warning) |
| `Space xx` | Toggle diagnostics panel (Trouble) |
| `Space cs` | Document symbol outline |

### Git & Tools inside Neovim
| Keys | Action |
| :--- | :--- |
| `Space gg` | Open LazyGit |
| `]h` / `[h` | Next / previous Git hunk |
| `Space gh p` | Preview Git hunk diff |
| `Space gh r` | Reset Git hunk |
| `:Lazy` | Manage plugins (update with `U`) |
| `:LazyExtras` | Enable/disable language packs (`lang.go`, `lang.python`, `lang.typescript`, etc.) |
| `:Mason` | Manage LSPs, linters, formatters, and debuggers |

---

## 5. C++, Rust & Linux Kernel Module Workflows

### C / C++ & Kernel Modules (`clangd` + `bear`)
```bash
# CMake projects (automatically generates compile_commands.json)
cmake -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build

# Make / Linux kernel module projects
bear -- make                 # Generates compile_commands.json for clangd
vng -r                       # Boot disposable KVM guest (~2s) to test insmod/dmesg safely
vng -r -- bash -c 'insmod ./hello.ko && dmesg | tail -n 5 && rmmod hello'
```
- Inside LazyVim C/C++ files: `Space cR` switches between header (`.h`/`.hpp`) and source (`.c`/`.cpp`).

### Rust (`rustup` + `rustaceanvim`)
```bash
cargo new myproj && cd myproj
vi src/main.rs               # rust-analyzer, clippy, and Cargo.toml crates.nvim load automatically
```
- Inside LazyVim Rust files: `Space ca` shows `rust-analyzer` code actions; `:RustLsp runnables` / `:RustLsp debuggables` runs or debugs targets with `codelldb`.

### Debugging (`nvim-dap` + `codelldb`)
| Keys | Action |
| :--- | :--- |
| `Space db` | Toggle breakpoint |
| `Space dc` | Start / Continue debugging |
| `Space di` / `Space do` | Step into / Step over |
| `Space du` | Toggle DAP UI |

---

## 6. Antigravity CLI (`agy`) Shortcuts
| Command | Action |
| :--- | :--- |
| `a` | Launch `agy` |
| `ac` | Continue most recent conversation |
| `ap` | Launch in Plan mode |
| `aa` | Launch with auto-accept edits |
| `ask "..."` | One-shot prompt (supports piping: `git diff \| ask "review"`) |
| `agyt` | Open `agy` in a side-by-side `tmux` pane |
| `/graphify .` | Inside `agy`: build local AST knowledge graph (`graphify-out/graph.html`) |
| `graphify explain "<sym>"` | Query symbol connections directly from terminal |
