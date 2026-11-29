<p align="right">
  <a href="README.md"><img src="assets/flag-de.png" width="16" height="12" alt="Deutsch" title="Zur deutschen Version wechseln" /></a>  
  <a href="README.en.md"><img src="assets/flag-gb.png" width="16" height="12" alt="English" title="Switch to English" /></a>  
  <a href="README.ru.md"><img src="assets/flag-ru.png" width="16" height="12" alt="Русский" title="Переключиться на русскую версию" /></a>
</p>

# <img src="assets/vhstack.svg" width="28" height="28" alt="vhstack" style="vertical-align:middle; margin-right: 6px;" /> nvimpp – Neovim as a C/C++ IDE

[![Version](https://img.shields.io/github/v/tag/vhstack/nvimpp?label=version&sort=semver&color=8b8fd9)](https://github.com/vhstack/nvimpp/tags)

[![CI](https://github.com/vhstack/nvimpp/actions/workflows/ci.yml/badge.svg)](https://github.com/vhstack/nvimpp/actions/workflows/ci.yml)

This repository contains an optimized Neovim configuration for C/C++ development with powerful plugins for 
auto-completion, syntax highlighting, Git integration, and more. The setup is intentionally 
lightweight — fast to start, focused on essentials, and easy to customize to suit your needs.

![nvimpp – IDE in the terminal: Telescope, Neo-tree, Outline, LSP, diagnostics](assets/ide.gif)

nvimpp is part of [vhstack](https://github.com/vhstack/vhstack). There, a single command sets up prompt, tmux and Neovim together:

```bash
curl -sL https://raw.githubusercontent.com/vhstack/vhstack/main/install.sh | bash
```

## 🚀 Features

- **LSP support** for C/C++ with automatic completion
- **Syntax highlighting** with Treesitter
- **Git integration** directly in Neovim
- **Advanced file navigation** with Telescope and NeoTree
- **Terminal integration** for smooth development workflows

## 📦 Installed Plugins

|Plugin        | Description                                            |
|--------------|--------------------------------------------------------|
|`telescope`   | Advanced fuzzy search and file navigation              |
|`lsp`         | Language Server Protocol (LSP) support for C/C++       |
|`mason`       | Easy management of LSP servers, debuggers, and linters |
|`cmp`         | Auto-completion engine for an improved coding workflow |
|`conform`     | Support for code formatting                            |
|`lualine`     | Customizable status line with file information         |
|`gitsigns`    | Git integration with inline diff display               |
|`treesitter`  | Enhanced syntax highlighting for C/C++                 |
|`toggleterm`  | Integrated terminal within Neovim                      |
|`outline`     | Symbol outline view (e.g., classes, functions)         |
|`autopairs`   | Automatic pairing of brackets and quotes               |
|`comments`    | Easy commenting of code blocks                         |
| `ansi`       | Render colored ANSI escape sequences                   |
|`colorizer`   | Highlights color codes (e.g., `#RRGGBB`) in their color|
|`buffline`    | Enhanced buffer navigation                             |
|`blankline`   | Visual representation of indent levels                 |
|`neotree`     | File manager for improved navigation                   |
|`neogen`      | Documentation generator within source code             |
|`dashboard`   | Start screen for Neovim with quick access              |
|`whichkey`    | Quick display of keybindings                           |
|`transparent` | Transparency mode for your color scheme                |

## 🎨 Themes

**Installed color themes:**

- kanagawa
- onedark
- glowbeam
- catppuccin (catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha)

**Default Theme:**  
The Catppuccin color scheme is set as the default; transparency is **disabled** by default (`vim.g.is_transparency_enabled = false`).


**Option for light themes:**  
You can use `catppuccin-latte` (a light variant of Catppuccin) or install other themes that better suit your style.

## 📥 Installation

1. **Install the prerequisites:** Neovim ≥ 0.10 (0.11+ is detected automatically), ripgrep and clangd

    ```sh
    sudo apt install ripgrep clangd
    # Neovim: apt often ships too old versions (Ubuntu 24.04: 0.9.5), so use the official release
    mkdir -p ~/.local/opt ~/.local/bin
    curl -L https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz | tar xz -C ~/.local/opt
    ln -sf ~/.local/opt/nvim-linux-x86_64/bin/nvim ~/.local/bin/nvim
    # arm64: nvim-linux-arm64 instead of nvim-linux-x86_64 · macOS: brew install neovim ripgrep llvm
    ```

2. **Clone the repository & remove the Git directory:**

    ```sh
    git clone --depth 1 https://github.com/vhstack/nvimpp ~/.config/nvim
    rm -rf ~/.config/nvim/.git ~/.config/nvim/assets ~/.config/nvim/README*.md
    ```

3. **Sync plugins** – on the first launch of Neovim, `lazy.nvim` installs all plugins automatically  
4. **Install LSPs & tools** via Mason by running `:Mason` in Neovim

Optional: To install `clangd`, open Neovim and run:
```vim
:MasonInstall clangd cmake-language-server
```

`tree-sitter-cli` (syntax highlighting on Neovim 0.11+) is installed automatically via Mason on first start; alternatively `brew install tree-sitter-cli` or the binary from the [tree-sitter releases](https://github.com/tree-sitter/tree-sitter/releases) in `~/.local/bin`.

## 🖥️ Terminal Font

It is recommended to install a Nerd Font to ensure optimal display of symbols and glyphs in the terminal.

Nerd Fonts are available at [Nerd Fonts](https://www.nerdfonts.com/).

Great options include: Cascadia Code, FiraCode, DejaVu Sans Mono, and Cousine.

## 🛠 Custom Configuration

The `~/.config/nvim/lua/custom` directory comes with two sample scripts to help you add your own 
configuration tweaks without modifying the main setup:

- [_preload.lua](lua/custom/_preload.lua)
- [_postload.lua](lua/custom/_postload.lua)

To use the custom configuration, rename the template files:

```bash
mv ~/.config/nvim/lua/custom/_preload.lua ~/.config/nvim/lua/custom/preload.lua
mv ~/.config/nvim/lua/custom/_postload.lua ~/.config/nvim/lua/custom/postload.lua
```

By adjusting these files, you can add your own extensions like keybindings, plugins, or Lua code 
without altering the main configuration—your changes will remain intact during future updates.

### 📜 `lua/custom/preload.lua`

- **Loaded at Neovim startup.**  
- Set global or environment variables or perform basic initializations here.  
- **Example**: Set LSP flags, load themes, adjust global options.

Available variables in `preload.lua`:

|Variable | Description | Default |
|---|---|--- |
|`vim.g.colorscheme` | Sets the Neovim color scheme | `'catppuccin'` |
|`vim.g.is_transparency_enabled` | Enables/disables transparency | `false` |
|`vim.g.is_lsp_enabled` | Enables/disables LSP features | `true` |
|`vim.g.is_git_enabled` | Enables/disables Git features | `true` |

### 📜 `lua/custom/postload.lua`

- **Loaded after the main configuration.**  
- Ideal for **keymaps**, **UI tweaks**, and **fine-tuning** post-initialization.  
- **Example**: Keymap changes, color adjustments, status line tweaks.

## ⌨️ Keybindings

This is an overview of the most important keybindings defined in this Neovim configuration. 
The mappings are set up in Lua and cover a variety of features, from navigation to plugin-specific commands.

### Global Leader Key

|Shortcut  | Description |
|--------- | ---------- |
|`<Space>` | Leader key |

### Function Keys

|Shortcut           | Description                            |
|------------------ | -------------------------------------- |
|`<F2>`             | Grep for word under cursor             |
|`<F5>`             | Generate documentation with Neogen     |
|`<F8>`             | Toggle ANSI color rendering            |
|`<F9>`,`<leader>m` | Run `make`                             |
|`<F10>`            | Run `make clean` & `make -j3`          |
|`<F12>`            | Close buffer                           |

### Navigation

|Shortcut | Description       |
|-------  | ----------------- |
|`<C-k>`  | Move window up    |
|`<C-j>`  | Move window down  |
|`<C-h>`  | Move window left  |
|`<C-l>`  | Move window right |
|`<C-w>`  | Switch window     |

### NeoTree

|Shortcut             | Description                |
|-------------------- | -------------------------- |
|`<leader>e`, `<C-e>` | Toggle NeoTree (sidebar)   |
|`<leader>E`          | Open NeoTree in float      |
|`<leader>gs`         | Show Git status in NeoTree |

### Telescope

|Shortcut | Description |
|---|--- |
|`<leader><leader>` | Recently opened files |
|`<leader>ff`, `<C-f>` | Find files |
|`<leader>fw`, `F2`    | Find word  |
|`<leader>fg`, `<C-g>` | Live grep search |
|`<leader>fb`, `<C-b>` | Open buffers |
|`<leader>fh` | Search help tags |

### Git (Telescope)

|Shortcut | Description |
|---|--- |
|`<leader>gb` | Git branches |
|`<leader>gc` | Git commits |
|`<leader>gd` | Git status (Telescope) |

### Comments

|Shortcut | Description |
|---|--- |
|`<leader>/` | Toggle comment |

### Splits

|Shortcut | Description |
|---|--- |
|`\|` | Vertical split (`:vsplit`)  |
|`\`  | Horizontal split (`:split`) |

### Tabs

|Shortcut | Description |
|---|--- |
|`<Tab>`, `<C-right>` | Next tab |
|`<S-Tab>`, `<C-left>` | Previous tab |
|`<C-S-right>` | Move tab right |
|`<C-S-left>` | Move tab left |

### Terminal

|Shortcut | Description |
|---|--- |
|`<leader>tt` | Floating terminal |
|`<leader>th` | Horizontal terminal |
|`<leader>tv` | Vertical terminal |

### LSP

|Shortcut | Description |
|---|--- |
|`<leader>lx`, `<C-x>` | Diagnostics with Telescope |
|`<leader>lX` | Diagnostics as float |
|`[d`, `ö` | Go to previous diagnostic |
|`]d`, `ä` | Go to next diagnostic |
|`<leader>la` | Code actions |
|`<leader>ld`, `gd`, `<C-p>` | Go to definition |
|`<leader>lD`, `gD` | Go to declaration |
|`<leader>lk`, `<S-k>` | Hover documentation |
|`<leader>lr`, `gr` | Show references |
|`<leader>lt`, `gt`, `<C-t>` | Show type definition |
|`<leader>lR` | Rename |
|`<leader>lF` | Format |
|`<leader>lp` | Generate `compile_commands` |
|`gi` | Go to implementation |
|`gx` | Diagnostics list |
|`<C-o>` | Go back |

### Misc

|Shortcut | Description |
|---|--- |
|`Y` | Yank entire line |
|`u` | Undo |
|`U` | Redo |
|`+` | Increment number |
|`-` | Decrement number |
|`<leader>n` | Toggle line numbers |
|`<leader>w` | Save file |
|`<leader>x` | Close buffer |
|`<leader>q` | Quit Neovim |
|`<leader>s` | Sort buffers by tabs |
|`<leader>h` | Highlight word or selection |
|`<leader>H` | Clear all highlights |
|`<leader>T` | Toggle transparency |
|`<leader>pl` | Open Lazy plugins |
|`<leader>pm` | Open Mason plugins |
|`<C-s>` | Toggle symbol outline |
|`g-` | Jump between changes |

---

MIT License · part of [vhstack](https://github.com/vhstack/vhstack)
