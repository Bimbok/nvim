<div align="center">

# Matugen LazyVim

**A wallpaper-adaptive, transparent [LazyVim](https://github.com/LazyVim/LazyVim) configuration powered by [Matugen](https://github.com/InioX/matugen), dynamic `SIGUSR1` hot-reloading, Monaspace typography, and lazy-loaded developer tooling.**

[![Neovim](https://img.shields.io/badge/Neovim-0.13-57A143?style=for-the-badge&logo=neovim&logoColor=white)](https://neovim.io)
[![Startup](https://img.shields.io/badge/Startup-22.04ms-bece7f?style=for-the-badge&logo=speedtest&logoColor=1a1110)](https://github.com/folke/lazy.nvim)
[![Loaded on Start](https://img.shields.io/badge/Loaded_on_Start-3%2F61-a9c7ff?style=for-the-badge)](https://github.com/folke/lazy.nvim)
[![Theme](https://img.shields.io/badge/Theme-Matugen_Dynamic-ffb4ab?style=for-the-badge)](https://github.com/InioX/matugen-themes)
[![Base](https://img.shields.io/badge/Base-LazyVim-cba6f7?style=for-the-badge)](https://github.com/LazyVim/LazyVim)
[![License](https://img.shields.io/badge/License-Apache_2.0-faba72?style=for-the-badge)](./LICENSE)

<br />

<img width="1200" alt="Editor" src="./Sample/editor.png" />

<br /><br />

<img width="1200" alt="Dashboard" src="./Sample/dashboard.png" />

<br />

*`22.04ms` startup with `3/61` plugins loaded at launch — styled dynamically from the active desktop wallpaper.*

---

## Highlights

| Area | What's Inside |
| :--- | :--- |
| **Dynamic Theming** | Native Lua `colors/matugen.lua` + `lua/lualine/themes/matugen.lua` with live `SIGUSR1` hot-reloading |
| **Transparent Glass UI** | Translucent floats, `bufferline` (`thin`), `lualine` pills, `noice`, `blink.cmp`, and `telescope` |
| **Typography** | Tuned for Kitty with `Monaspace` (`MonaspiceNe` code + `MonaspiceRn` cursive italics) |
| **Navigation** | [`fyzenor`](https://github.com/Bimbok/fyzenor) file manager, `telescope` (`fzf-native`), `flash.nvim`, `reach.nvim` |
| **Completion & LSP** | `blink.cmp` (ghost text, signature help, auto-brackets) + Treesitter (`main`) + LazyVim lang extras |
| **Workflow & Media** | `toggleterm` runner (`<leader>cL`), `bimagic` git wizard, `render-markdown`, `mdmath`, `csvview`, `image.nvim` |

---

## Matugen & Live Theme Reloading

Instead of a static colorscheme, [Bimbok/matugen](https://github.com/Bimbok/matugen) writes `colors/matugen.lua` using the [InioX/matugen-themes](https://github.com/InioX/matugen-themes) native Lua workflow with HSL vivid tuning and transparent UI overrides. Whenever your wallpaper changes, `pkill -SIGUSR1 nvim` triggers the `MatugenReload` autocmd in `lua/config/autocmds.lua` to reload `colorscheme matugen` and refresh `lualine` live without restarting Neovim (and updates `smear-cursor` only if it is already loaded via `package.loaded`).

</div>

```toml
# ~/.config/matugen/config.toml (paired with [config.custom_colors])
[templates.neovim]
input_path = '~/.config/matugen/templates/nvim-matugen.lua'
output_path = '~/.config/nvim/colors/matugen.lua'
post_hook = 'pkill -SIGUSR1 nvim || true'
```

<div align="center">

---

## Feature Breakdown

### UI & Motion

`snacks.nvim` (`BIMBOK` dashboard, indent & scope guides, smooth scroll, notifier, zen `<leader>z`, zoom `<leader>Z`) • `lualine.nvim` (custom `matugen` theme, rounded mode/clock pills) • `bufferline.nvim` (transparent `thin` tabs with LSP diagnostics) • `noice.nvim` • `smear-cursor.nvim` • `tiny-glimmer.nvim` • `hardtime.nvim` • `auto-save.nvim` • `nvim-treesitter-context` • `rainbow-delimiters.nvim`

### Editing, Languages & Media

`blink.cmp` • `nvim-treesitter` (`main` branch, 30 parsers) • `nvim-lspconfig` (`lua_ls`, `bashls`, `fish_lsp`) • `conform.nvim` (manual format via `<leader>jf`, async notification) • `ccc.nvim` (`<leader>cp`, built-in color highlighter) • `render-markdown.nvim` (`<leader>mt`) • `mdmath.nvim` • `csvview.nvim` & `rainbow_csv` • `image.nvim` (Kitty backend) • `img-clip.nvim` (`<leader>ip`) • `gitsigns.nvim` (inline blame) • `gitgraph.nvim` (`<leader>gl`) • `undotree` (`<leader>uu`) • `cord.nvim` • local `snippets/`

### Enabled LazyVim Extras & Imports

| Source | Modules |
| :--- | :--- |
| `lazyvim.json` | `lang.clangd`, `lang.git`, `lang.go`, `lang.java`, `lang.markdown`, `lang.toml`, `util.dot` |
| `lua/config/lazy.lua` | `lang.typescript`, `lang.json`, `formatting.prettier`, `linting.eslint`, `lang.python` |

---

## Project Structure

</div>

```text
~/.config/nvim
├── init.lua                        # Bootstraps lazy.nvim and LazyVim
├── lazyvim.json                    # Enabled LazyVim extras
├── colors/
│   └── matugen.lua                 # Generated Matugen colorscheme (SIGUSR1 hot-reloaded)
├── lua/
│   ├── config/
│   │   ├── autocmds.lua            # Matugen SIGUSR1 reload & package.json auto-install
│   │   ├── keymaps.lua             # RunCurrentFile (<leader>cL) for C/C++/Py/JS/Java/Go/Rust/ASM/Sh
│   │   ├── lazy.lua                # Plugin manager & language imports
│   │   └── options.lua             # Scrolloff, smoothscroll, clean fillchars, clipboard
│   ├── lualine/themes/
│   │   └── matugen.lua             # Dynamic Lualine theme synced to _G.matugen_palette
│   └── plugins/
│       ├── bimagic.lua             # Floating Bimagic Git Wizard (<leader>gm)
│       ├── blink.lua               # blink.cmp completion & signature windows
│       ├── bufferline.lua          # Transparent thin BufferLine setup
│       ├── colorscheme.lua         # Active Matugen loader with tokyonight fallback
│       ├── image.lua               # image.nvim (Kitty) & img-clip.nvim
│       ├── lsp_config.lua          # render-markdown, mdmath, csvview, rainbow_csv, lspconfig
│       ├── lualine.lua             # Pill-styled transparent statusline
│       ├── telescope.lua           # Telescope + fzf-native dropdown pickers
│       ├── treesitter.lua          # nvim-treesitter (main) parser & highlight config
│       └── ui.lua                  # Snacks, Noice, ToggleTerm, Fyzenor, Flash, Conform, etc.
└── snippets/
    └── cpp.json                    # Custom C++ snippets
```

<div align="center">

---

## Key Mappings

| Key | Action | Plugin / Module |
| :--- | :--- | :--- |
| `<leader>ff` / `<leader>fg` | Find files / Live grep | `telescope.nvim` |
| `<leader>fb` / `<leader>fr` | Open buffers / Recent files | `telescope.nvim` |
| `<leader>-` / `<leader>cw` | Open Fyzenor (current file / CWD) | `fyzenor` |
| `<leader>rb` / `<leader>rm` | Switch buffers / Jump to marks | `reach.nvim` |
| `s` / `S` | Flash jump / Treesitter jump | `flash.nvim` |
| `<C-\>` / `<leader>'` | Toggle floating terminal | `toggleterm.nvim` |
| `<leader>cL` | Compile & run current file | `keymaps.lua` |
| `<leader>jf` | Format current buffer | `conform.nvim` |
| `<leader>cp` | Open color picker | `ccc.nvim` |
| `<leader>mt` | Toggle rendered Markdown | `render-markdown.nvim` |
| `<leader>ip` | Paste image from clipboard | `img-clip.nvim` |
| `<leader>gl` / `<leader>gm` | Git graph / Bimagic Git Wizard | `gitgraph` / `bimagic` |
| `<leader>z` / `<leader>Z` | Zen mode / Zoom mode | `snacks.nvim` |
| `<leader>uu` / `<leader>cx` | UndoTree / Treesitter Context | `undotree` / `ts-context` |

---

## Requirements

| Tier | Tools |
| :--- | :--- |
| **Required** | `neovim` (`0.10+`, tested on `0.13`), `git`, `ripgrep`, a Nerd Font (`otf-monaspace-nerd` recommended) |
| **Recommended** | `matugen`, `kitty` (for `image.nvim` & translucency), `fd`, `gcc`/`clang`, `make`, `wl-clipboard`/`xclip` |
| **Optional Tooling** | `fyzenor`, `bimagic`, `node`, `python3`, `go`, `rustc`, `nasm`, `java`, `stylua`, `clang-format`, `ruff`, `isort`, `prettier`, `shfmt` |

---

## Installation

</div>

```bash
mv ~/.config/nvim ~/.config/nvim.bak
git clone -b arch https://github.com/Bimbok/nvim ~/.config/nvim
nvim
```

<div align="center">

*On first launch, `lazy.nvim` installs all plugins automatically. If `colors/matugen.lua` hasn't been generated yet, Neovim safely falls back to `tokyonight` until Matugen runs.*

---

## Ecosystem

| Component | Role | Repository |
| :---: | :---: | :---: |
| **matugen** | Generates `colors/matugen.lua` and triggers live `SIGUSR1` reloads | [Bimbok/matugen](https://github.com/Bimbok/matugen) |
| **hypr** | Native Hyprland Lua configuration | [Bimbok/hypr](https://github.com/Bimbok/hypr) |
| **kitty** | Wayland terminal providing transparency and Kitty Graphics | [Bimbok/kitty](https://github.com/Bimbok/kitty) |
| **tmux** | Terminal multiplexer with Vim-style navigation | [Bimbok/tmux](https://github.com/Bimbok/tmux) |
| **fish** | Default shell using Neovim as local `$EDITOR` | [Bimbok/fish](https://github.com/Bimbok/fish) |
| **fyzenor** | Integrated terminal file manager (`<leader>-` / `<leader>cw`) | [Bimbok/fyzenor](https://github.com/Bimbok/fyzenor) |
| **fastfetch** | System overview presets | [Bimbok/fastfetch](https://github.com/Bimbok/fastfetch) |
| **mpv** | Wayland media player configuration | [Bimbok/mpv](https://github.com/Bimbok/mpv) |

---

## Notes & License

Transparency and background blur are handled by your terminal/compositor (configured for **Kitty** + **Hyprland**).
Explicitly saving `package.json` runs `npm install` asynchronously in that file's directory via `ReactConfig` in `lua/config/autocmds.lua` (`package.json` is excluded from `auto-save.nvim`).

Licensed under **Apache 2.0** — see [LICENSE](./LICENSE).

</div>
