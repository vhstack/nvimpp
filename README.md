<p align="right">
  <a href="README.md"><img src="assets/flag-de.png" width="16" height="12" alt="Deutsch" title="Zur deutschen Version wechseln" /></a>  
  <a href="README.en.md"><img src="assets/flag-gb.png" width="16" height="12" alt="English" title="Switch to English" /></a>  
  <a href="README.ru.md"><img src="assets/flag-ru.png" width="16" height="12" alt="Русский" title="Переключиться на русскую версию" /></a>
</p>

# <img src="assets/vhstack.svg" width="28" height="28" alt="vhstack" style="vertical-align:middle; margin-right: 6px;" /> nvimpp – Neovim als C/C++-IDE

[![Version](https://img.shields.io/github/v/tag/vhstack/nvimpp?label=version&sort=semver&color=8b8fd9)](https://github.com/vhstack/nvimpp/tags)

[![CI](https://github.com/vhstack/nvimpp/actions/workflows/ci.yml/badge.svg)](https://github.com/vhstack/nvimpp/actions/workflows/ci.yml)

Dieses Repository enthält eine optimierte **Neovim**-Konfiguration für die **C/C++-Entwicklung** 
mit leistungsstarken Plugins für Autovervollständigung, Syntaxhervorhebung, Git-Integration und mehr.
Das Setup ist bewusst schlank gehalten – schnell startklar, fokussiert auf das Wesentliche und lässt sich leicht an 
deine eigenen Bedürfnisse anpassen. 

![nvimpp – IDE im Terminal: Telescope, Neo-tree, Outline, LSP, Diagnostics](assets/ide.gif)

nvimpp gehört zu [vhstack](https://github.com/vhstack/vhstack). Dort richtet ein Befehl Prompt, Tmux und Neovim zusammen ein:

```bash
curl -sL https://raw.githubusercontent.com/vhstack/vhstack/main/install.sh | bash
```

## 🚀 Features
- **LSP-Unterstützung** für C/C++ mit automatischer Vervollständigung
- **Syntax-Highlighting** mit Treesitter
- **Git-Integration** direkt in Neovim
- **Erweiterte Datei-Navigation** mit Telescope und NeoTree
- **Terminal-Integration** für reibungslose Entwicklungsabläufe

## 📦 Installierte Plugins

| Plugin        | Beschreibung                                                |
|---------------|-------------------------------------------------------------|
| `telescope`   | Erweiterte Fuzzy-Suche und Datei-Navigation                 |
| `lsp`         | Language Server Protocol (LSP) für C/C++-Unterstützung      |
| `mason`       | Einfaches Management von LSP-Servern, Debuggern und Lintern |
| `cmp`         | Auto-Completion-Engine für besseren Code-Workflow           |
| `conform`     | Unterstützung für Code-Formatierung                         |
| `lualine`     | Anpassbare Statusleiste mit Dateiinformationen              |
| `gitsigns`    | Git-Integration mit Inline-Diff-Anzeige                     |
| `treesitter`  | Verbesserte Syntaxhervorhebung für C/C++                    |
| `toggleterm`  | Integriertes Terminal in Neovim                             |
| `outline`     | Anzeige der Symbolstruktur (z. B. Klassen, Funktionen)      |
| `autopairs`   | Automatische Klammer- und Anführungszeichen-Paare           |
| `comments`    | Einfaches Kommentieren von Codeblöcken                      |
| `ansi`        | Darstellung farbiger ANSI-Sequenzen                         |
| `colorizer`   | Farbliche Hervorhebung von Farbcodes (z. B. `#RRGGBB`)      |
| `buffline`    | Erweiterte Buffer-Navigation                                |
| `blankline`   | Visuelle Darstellung von Einrückungen                       |
| `neotree`     | Dateimanager für verbesserte Navigation                     |
| `neogen`      | Dokumentations-Generator im Quelltext                       |
| `dashboard`   | Startbildschirm für Neovim mit Schnellzugriff               |
| `whichkey`    | Schnelle Anzeige von Tastenkombinationen                    |
| `transparent` | Transparenz-Modus für das Farbschema                        |

## 🎨 Themen

**Installierte Farbthemen:**
- kanagawa
- onedark
- glowbeam
- catppuccin (catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha)

**Standard-Theme:**  
Das catppuccin-Farbschema ist standardmäßig aktiviert; die Transparenz ist standardmäßig **deaktiviert** (`vim.g.is_transparency_enabled = false`).

**Option für helle Themes:**  
Fans von hellen Themes können nutzen:
`catppuccin-latte` (Variante von catppuccin) oder weitere Themes installieren.

## 📥 Installation

1. **Voraussetzungen installieren:** Neovim ≥ 0.10 (0.11+ wird automatisch erkannt), ripgrep und clangd
   ```sh
   sudo apt install ripgrep clangd
   # Neovim: apt liefert oft zu alte Versionen (Ubuntu 24.04: 0.9.5), daher das offizielle Release
   mkdir -p ~/.local/opt ~/.local/bin
   curl -L https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz | tar xz -C ~/.local/opt
   ln -sf ~/.local/opt/nvim-linux-x86_64/bin/nvim ~/.local/bin/nvim
   # arm64: nvim-linux-arm64 statt nvim-linux-x86_64 · macOS: brew install neovim ripgrep llvm
   ```
2. **Repository klonen & Git-Verzeichnis entfernen:**
   ```sh
   git clone --depth 1 https://github.com/vhstack/nvimpp ~/.config/nvim
   rm -rf ~/.config/nvim/.git ~/.config/nvim/assets ~/.config/nvim/README*.md
   ```
3. **Plugins synchronisieren** – beim ersten Start von Neovim installiert `lazy.nvim` alle Plugins automatisch
4. **LSPs & Tools installieren** über Mason (`:Mason` in Neovim ausführen)

```sh
# Optional: Um clangd zu installieren, öffne Neovim und führe folgenden Befehl aus:
:MasonInstall clangd cmake-language-server
```

`tree-sitter-cli` (Syntax-Highlighting ab Neovim 0.11) installiert nvimpp beim ersten Start automatisch über Mason; alternativ `brew install tree-sitter-cli` oder die Datei aus den [tree-sitter-Releases](https://github.com/tree-sitter/tree-sitter/releases) nach `~/.local/bin`.

## 🖥️ Terminal-Schriftart
Es wird empfohlen, einen Nerd Font zu installieren, um eine optimale Darstellung von Symbolen und Glyphen im Terminal zu gewährleisten.

Nerd Fonts sind unter [nerdfonts.com](https://www.nerdfonts.com/) verfügbar. 

Gute Schriftarten fürs Coden sind: **Cascadia**, **FiraCode**, **DejaVuSansM**, **Cousine**


## 🛠 Benutzerdefinierte Konfiguration
Das Verzeichnis `~/.config/nvim/lua/custom` wird mit zwei Beispielskripten ausgeliefert, die dir helfen, 
eigene Konfigurationsanpassungen vorzunehmen – ohne die Hauptkonfiguration zu verändern:

- [_preload.lua](lua/custom/_preload.lua)
- [_postload.lua](lua/custom/_postload.lua)

Wenn du die benutzerdefinierte Konfiguration verwenden willst, benenne die Vorlagendateien um:

```bash
mv ~/.config/nvim/lua/custom/_preload.lua ~/.config/nvim/lua/custom/preload.lua
mv ~/.config/nvim/lua/custom/_postload.lua ~/.config/nvim/lua/custom/postload.lua
```

Durch die Anpassung dieser Dateien kannst du eigene Erweiterungen wie Keybindings, Plugins oder Lua-Code ergänzen, 
ohne Änderungen an der Hauptkonfiguration vornehmen zu müssen – auch bei zukünftigen Aktualisierungen bleibt 
deine Konfiguration erhalten.

### 📜 `lua/custom/preload.lua`
- **Wird beim Starten von Neovim geladen.**
- Hier kannst du **globale Variablen** setzen, Umgebungsvariablen definieren oder grundlegende Initialisierungen vornehmen.
- **Beispiel**: LSP-Flag setzen, Themes laden, globale Optionen anpassen.

Folgende Variablen können im `preload.lua` angepasst werden:

| **Variable**                    | **Beschreibung**                                  | **Standardwert**           |
|----------------------------------|--------------------------------------------------|----------------------------|
| `vim.g.colorscheme`              | Setzt das Farbschema von Neovim                  | `'catppuccin'`             |
| `vim.g.is_transparency_enabled`  | Aktiviert/deaktiviert die Transparenz            | `false`                    |
| `vim.g.is_lsp_enabled`           | Aktiviert/deaktiviert LSP-Funktionen             | `true`                     |
| `vim.g.is_git_enabled`           | Aktiviert/deaktiviert Git-Funktionen.            | `true`                     |

### 📜 `lua/custom/postload.lua`
- **Wird nach dem Laden der Hauptkonfiguration geladen.**
- Ideal für **Keymaps**, **UI-Anpassungen** und **Feintuning** nach der initialen Konfiguration.
- **Beispiel**: Keymap-Änderungen, Farben, Statusline-Anpassungen.

## ⌨️ Grundlegende Tastenkombinationen
Dies ist eine Übersicht der wichtigsten Tastenkombinationen, die in meiner Neovim-Konfiguration definiert sind. 
Die Tasten sind als Lua-Key-Mappings konfiguriert und decken eine Vielzahl von Funktionen ab, von der Navigation bis hin zu spezifischen Plugins.
Diese Übersicht hilft dir, schnell die wichtigsten Befehle zu finden und zu nutzen.


### Globale Leader Taste

| Kürzel    | Bedeutung    |
| --------- | ------------ |
| `<Space>` | Leader Taste |

### F-Tasten

| Kürzel              | Bedeutung                                   |
| ------------------- | ------------------------------------------- |
| `<F2>`              | Nach Wort unter dem Cursor suchen           |
| `<F5>`              | Neogen-Dokumentation generieren             |
| `<F8>`              | ANSI-Farbdarstellung umschalten             |
| `<F9>`,`<leader>m`  | `make` ausführen                            |
| `<F10>`             | `make clean` & `make -j3` ausführen         |
| `<F12>`             | Buffer schließen                            |

### Navigation

| Kürzel  | Bedeutung           |
| ------- | ------------------- |
| `<C-k>` | Fenster nach oben   |
| `<C-j>` | Fenster nach unten  |
| `<C-h>` | Fenster nach links  |
| `<C-l>` | Fenster nach rechts |
| `<C-w>` | Fenster wechseln    |

### NeoTree

| Kürzel                | Bedeutung                     |
| --------------------- | ----------------------------- |
| `<leader>e`, `<C-e>`  | NeoTree links an-/ausschalten |
| `<leader>E`           | NeoTree als Float anzeigen    |
| `<leader>gs`          | Git-Status in NeoTree         |

### Telescope

| Kürzel                     | Bedeutung                    |
| -------------------------- | ---------------------------- |
| `<leader><leader>`         | Zuletzt geöffnete Dateien    |
| `<leader>ff`, `<C-f>`      | Dateien suchen               |
| `<leader>fw`, `F2`         | Wort unter dem Cursor suchen |
| `<leader>fg`, `<C-g>`      | Live-Grep-Suche              |
| `<leader>fb`, `<C-b>`      | Geöffnete Buffer             |
| `<leader>fh`               | Hilfetags durchsuchen        |

### Git (Telescope)

| Kürzel       | Bedeutung    |
| ------------ | ------------ |
| `<leader>gb` | Git-Branches           |
| `<leader>gc` | Git-Commits            |
| `<leader>gd` | Git-Status (Telescope) |

### Kommentare

| Kürzel      | Bedeutung            |
| ----------- | -------------------- |
| `<leader>/` | Kommentar umschalten |

### Splits

| Kürzel | Bedeutung           |
| ------ | ------------------- |
| `\|`   | Vertikaler Split    |
| `\`    | Horizontaler Split  |

### Tabs

| Kürzel                 | Bedeutung                   |
| ---------------------- | --------------------------- |
| `<Tab>`, `<C-right>`   | Nächsten Tab wechseln       |
| `<S-Tab>`, `<C-left>`  | Vorherigen Tab wechseln     |
| `<C-S-right>`          | Tab nach rechts verschieben |
| `<C-S-left>`           | Tab nach links verschieben  |

### Terminal

| Kürzel       | Bedeutung             |
| ------------ | --------------------- |
| `<leader>tt` | Terminal (Float)      |
| `<leader>th` | Terminal (Horizontal) |
| `<leader>tv` | Terminal (Vertikal)   |

### LSP

| Kürzel                      | Bedeutung                   |
| --------------------------- | --------------------------- |
| `<leader>lx`, `<C-x>`       | Diagnostik mit Telescope    |
| `<leader>lX`                | Diagnostik als Float        |
| `[d`, `ö`                   | Zur vorherigen Diagnose     |
| `]d`, `ä`                   | Zur nächsten Diagnose       |
| `<leader>la`                | Code-Aktionen               |
| `<leader>ld`, `gd`, `<C-p>` | Zur Definition springen     |
| `<leader>lD`, `gD`          | Zur Deklaration springen    |
| `<leader>lk`, `<S-k>`       | Hover-Dokumentation         |
| `<leader>lr`, `gr`          | Referenzen anzeigen         |
| `<leader>lt`, `gt`, `<C-t>` | Typdefinition anzeigen      |
| `<leader>lR`                | Umbenennen                  |
| `<leader>lF`                | Formatieren                 |
| `<leader>lp`                | `compile_commands` erzeugen |
| `gi`                        | Implementierung anzeigen    |
| `gx`                        | Diagnose-Liste anzeigen     |
| `<C-o>`                     | Zurück springen             |

### Sonstige

| Kürzel       | Bedeutung                             |
| ------------ | ------------------------------------- |
| `Y`          | Ganze Zeile kopieren                  |
| `u`          | Rückgängig machen                     |
| `U`          | Wiederherstellen                      |
| `+`          | Zahl inkrementieren                   |
| `-`          | Zahl dekrementieren                   |
| `<leader>n`  | Zeilennummern umschalten              |
| `<leader>w`  | Datei speichern                       |
| `<leader>x`  | Buffer schließen                      |
| `<leader>q`  | Neovim beenden                        |
| `<leader>s`  | Buffer nach Tabs sortieren            |
| `<leader>h`  | Wort oder Auswahl farblich markieren  |
| `<leader>H`  | Alle Markierungen zurücksetzen        |
| `<leader>T`  | Transparenz umschalten                |
| `<leader>pl` | Lazy Plugins öffnen                   |
| `<leader>pm` | Mason Plugins öffnen                  |
| `<C-s>`      | Symbolübersicht (Outline) umschalten  |
| `g-`         | Zwischen Änderungen springen          |


---

MIT-Lizenz · Teil von [vhstack](https://github.com/vhstack/vhstack)
