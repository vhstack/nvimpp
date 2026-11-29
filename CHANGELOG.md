# Changelog

Dieses Projekt folgt [Semantic Versioning](https://semver.org/lang/de/).

Für eine Konfigurationssammlung gilt:

- **major** — Update braucht Handarbeit (Pfade, Keybindings, Breaking Change)
- **minor** — neue Funktionen, abwärtskompatibel
- **patch** — Fehlerbehebungen, Feinschliff

## [1.6.1] — 2026-11-29

### Behoben

- `nvim-treesitter`: unter NVim 0.11 auf Commit `90cd658` festgenagelt. Ab
  `c82bf96f` verlangt `main` NVim 0.12 und bricht unter 0.11 mit
  `attempt to index field 'list'` ab, ohne Syntax-Highlighting
- Erster Start unter NVim 0.11+: Parser werden erst gebaut, wenn Mason das
  `tree-sitter-cli` installiert hat, statt mit sechs Fehlermeldungen zu
  scheitern; ein zu altes CLI im PATH (z. B. 0.20.x aus apt) wird erkannt
- NVim < 0.10 (z. B. 0.9.5 aus apt unter Ubuntu 24.04): ein Hinweis auf die
  Mindestversion statt Absturz in `lsp-progress.nvim`; Plugins bleiben aus
- README: Neovim über das offizielle Release statt `apt install neovim`
- `dashboard-nvim` von `63e83ad` auf `f787e34`: nutzt `vim.validate` in der
  zur NVim-Version passenden Form (alte Form entfällt mit NVim 1.0), läuft
  wieder unter 0.10

- `which-key`: ungültige Icon-Farben `grau` und `white` durch `grey` ersetzt

### Geändert

- `which-key` in den Dashboard-Farben (bei Catppuccin): Tasten peach, Gruppen
  und Icons blau, Pfeil gedämpft; Palette gemeinsam in `core/palette.lua`

### Neu

- Rauchtest `tests/run.sh` (Start, Dashboard, C++-Datei im Git-Repo); CI
  prüft damit NVim 0.9 (Abweisung), 0.10, 0.11, stable und nightly, auch
  wöchentlich

## [1.6.0] — 2026-11-29

### Neu

- `<leader>q` beendet Neovim (`:qa`); bei ungespeicherten Änderungen bricht es
  mit Hinweis ab und verwirft nichts

### Geändert

- Dashboard im Stil von vhstack.github.io: `NVIM` blau, `++` und Direkttasten
  peach, Schatten des Logos in gedecktem Ton; unter dem Logo nur noch die
  Version
- Dashboard: Footer einzeilig mit Startzeit (ganze ms), Plugin-Anzahl und
  `vhstack.github.io`
- Dashboard: Leader-Kürzel linksbündig, neuer Eintrag `Quit` (`SPC q` / `q`)
- Dashboard: Farben der Website bei dunklem Catppuccin, dieselben Rollen mit
  Latte-Tönen bei hellem; andere Farbschemata behalten ihre eigenen Farben
- Dashboard: in Fenstern unter 52 Spalten ein kompaktes Logo und zweizeiliger
  Footer, auch nach Größenänderung

## [1.5.5] — 2026-11-12

### Behoben

- `gitsigns`: unter NVim 0.10 auf Commit `3123632` festgenagelt. Ab
  `5eb287f` setzt gitsigns NVim 0.11 voraus und bricht unter 0.10 beim
  Öffnen jeder Datei in einem Git-Repo mit `opt: expected table, got string`
  ab. Ab NVim 0.11 folgt gitsigns weiter dem `main`-Branch. Bestehende
  0.10-Installationen: nach dem Update einmal `:Lazy sync`

## [1.5.4] — 2026-10-13

### Behoben

- `catppuccin`: auf Tag `v1.10.0` festgenagelt (`name = "catppuccin"`,
  `priority = 1000`). Der aktuelle `main`-Stand des Themes ruft unter
  NVim 0.12 ungeprüft `vim.pack.get` auf und bricht auf Builds ohne
  `vim.pack` beim Start mit `attempt to index field 'pack'` ab. Bestehende
  Installationen: nach dem Update einmal `:Lazy clean`, damit das alte
  Plugin-Verzeichnis `lazy/nvim` entfernt wird

## [1.5.3] — 2026-09-04

### Geändert

- Statusleiste (`lualine`): zeigt jetzt die Dateikodierung inklusive BOM
  rechts neben dem Dateityp; das Zeilenende-Symbol wandert aus der Mitte in
  dieselbe Sektion

## [1.5.2] — 2026-08-25

### Behoben

- `<leader>lp` (`GenerateCompileCommands`): clangd wurde unter NVim 0.11+ nur
  gestoppt, aber nicht neu gestartet (`LspRestart` kennt Server aus
  `vim.lsp.config` nicht) — jetzt Neustart über `client:stop()` und erneutes
  Anhängen in allen C/C++-Buffern, kein Neuöffnen mehr nötig
- `compile_commands.json`: gültiges JSON (kein Komma vor `]`), `file` zeigt auf
  die Quelldatei statt auf das letzte Token der Compilerzeile
- clangd ohne `--compile-commands-dir=build`: die Datei liegt per Konvention in
  der Projektwurzel und wird dort gefunden

## [1.5.1] — 2026-08-25

### Behoben

- `cmp-nvim-lsp` auf Commit `cbc7b02` gesetzt: beseitigt die Deprecation-Warnungen
  `client.is_stopped` / `client.request` (`:checkhealth vim.deprecated`) unter
  NVim 0.11+; bleibt kompatibel zu NVim 0.10
- `nvim-lspconfig`: unvollständiger Commit-Hash (`38de86f...`) durch den
  vollständigen Hash ersetzt (gleicher Stand)

## [1.5.0] — 2026-08-22

Erstes getaggtes Release. Der Stand entspricht der bisherigen Entwicklung auf
`main` (seit 2025-03-17).

### Enthalten

- Plugin-Verwaltung mit `lazy.nvim`, automatischer Bootstrap beim ersten Start
- LSP über `nvim-lspconfig` mit `mason.nvim` und `mason-tool-installer`
- Vervollständigung mit `nvim-cmp` (LSP, Buffer, Pfad, Cmdline, Signature-Help)
  und `LuaSnip`
- Syntax über `nvim-treesitter`, Formatierung über `conform.nvim`
- Navigation: `telescope.nvim`, `neo-tree.nvim`, `nvim-window-picker`,
  `outline.nvim`
- Oberfläche: `lualine.nvim`, `bufferline.nvim`, `dashboard-nvim`,
  `lsp-progress.nvim`, `indent-blankline.nvim`
- Git-Integration mit `gitsigns.nvim`, Tastenhilfe mit `which-key.nvim`,
  Terminal mit `toggleterm.nvim`
- Komfort: `nvim-autopairs`, `nvim-comment`, `neogen`, `nvim-colorizer.lua`,
  `vim-interestingwords`
- Themes: Catppuccin, Kanagawa, OneDark, Glowbeam sowie `transparent.nvim`
- Erweiterungspunkte `lua/custom/_preload.lua` und `lua/custom/_postload.lua`,
  die bei einem Update nicht überschrieben werden
- Versionskennung in `VERSION`, ausgewertet vom vhstack-Installer

### Hinweis

Vor diesem Tag wurde nicht versioniert. Die Startnummer spiegelt den Reifegrad
des Projekts, nicht eine Folge früherer Releases — v1.0.0 bis v1.4.x haben nie
existiert.

[1.5.0]: https://github.com/vhstack/nvimpp/releases/tag/v1.5.0
