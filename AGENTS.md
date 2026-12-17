# AGENTS.md — Clover Neovim Config

## What this is

Personal Neovim configuration using **lazy.nvim** as plugin manager. Not a library or plugin — no build, test, or lint commands exist.

## Boot sequence

`init.lua` → `require("config")` → `require("plugins")` (lazy.nvim setup) → colorscheme applied from `vim.g.theme`.

## Key files

| Path | Purpose |
|---|---|
| `init.lua` | Entry point; bootstraps lazy.nvim, loads config then plugins |
| `lua/config.lua` | Vim options, globals, leader key, filetype additions, Mason PATH |
| `lua/mappings.lua` | Keybinding definitions, exported as functions called by plugin inits |
| `lua/icons.lua` | Nerd Font icon tables for LSP kinds, devicons, statusline |
| `lua/custom.lua` | **Gitignored** — local/personal overrides (e.g. beancount path) |
| `lua/plugins/init.lua` | Master plugin list passed to `lazy.setup()` |
| `lua/plugins/*.lua` | Per-plugin configuration modules |
| `lua/plugins/opencode.lua` | OpenCode integration: keymaps, embedded TUI window, operator wrapper |

## Rules

- **Leader key is `,`** (comma), not space. All `<leader>` mappings assume this.
- **Hard tabs** — `expandtab = false`, `tabstop = 4`. Do not convert to spaces.
- `lua/custom.lua` is gitignored. Never edit it for tracked changes; it holds machine-local paths.
- `lazy-lock.json` is gitignored. Do not commit lock file changes.
- **不要自动 git commit** — 只有用户明确要求时才提交。

## Conventions

- Mappings are defined in `lua/mappings.lua` as exported functions (`M.lspconfig`, `M.telescope`, etc.), then called from plugin `init` or `config` callbacks. Follow this pattern when adding new keybindings.
- Plugin configs live in separate files under `lua/plugins/` and are referenced via `opts = function() return require("plugins.foo") end`. Do not inline large configs in `plugins/init.lua`.
- Plugin entry pattern: `lua/plugins/init.lua` + config `lua/plugins/<name>.lua` + mappings `lua/mappings.lua`.

## Architecture decisions

- **LSP**: mason-lspconfig with `automatic_enable = true`. Add servers to `ensure_installed` in mason.lua — no second registration needed.
- **Formatting**: none-ls.nvim (null-ls) with `stylua`, `prettier` (html/markdown/css only), `clang-format`. Sources in lua/plugins/none_ls.lua.
- **Completion**: blink.cmp (not nvim-cmp). Config in lua/plugins/blink.lua.
- **Markdown rendering**: render-markdown.nvim with `ft = { "markdown" }` lazy-loading, latex disabled.
- **Theme**: Default `github_dark` with `dark` background. Set via `vim.g.theme` / `vim.g.background` in lua/config.lua.
- **Breadcrumbs**: nvim-navic via barbecue.nvim in winbar. Attached on LspAttach when documentSymbolProvider available.
- **LSP attach flow**: mason installs → mason-lspconfig enables → LspAttach autocmd in lspconfig.lua runs mappings, navic, diagnostic config.

## Custom commands

- `:MasonInstallAll` — installs null-ls formatters listed in `null_ls_install_list` in mason.lua (stylua, prettier, shellcheck, clang-format).
- `:IndentToggle` — switches between tab/space indentation.

## Tools

- **CodeGraph** installed globally (`npm i -g @colbymchenry/codegraph`), initialized for project. MCP server configured in `~/.config/opencode/opencode.json`.
- **Archify** skill installed at `~/.config/opencode/skills/archify/` for architecture diagram generation.
- **OpenCode permissions**: configured to allow direct access to project directory (`~/project/**`) and opencode config (`~/.config/opencode/**`). Other external directories require approval.
- **opencode.nvim** plugin installed for Neovim-OpenCode integration (tracking `main` for OpenCode v2 support). Keymaps: `<C-a>` (ask), `<C-x>` (select), `go`/`goo` (operator), `<C-.>` (toggle OpenCode TUI), `<S-C-u>/<S-C-d>` (scroll).

## Gotchas

- LSP servers are auto-enabled by mason-lspconfig `automatic_enable = true`. Do not add a manual `vim.lsp.enable()` call.
- `async.nvim` cannot be removed — `refactoring.nvim` has a hard `require("async")` dependency.
- Stale plugin directories in `~/.local/share/nvim/lazy/` are NOT auto-cleaned by lazy.nvim. Manually `rm -rf` or run `:Lazy clean`.
- **blink.cmp `opts_extend` is sensitive** — removing `sources.compat` or `sources.completion.enabled_provider` breaks completion. All three entries must be present.
- **`blink.compat` must NOT be `optional = true`** — must be a required dependency.
- **blink.cmp must have `lazy = false`** — completion engine must load at startup.
- **nvim-treesitter tracks `main`, not `master`** — `branch = "main"` is set explicitly; `master` is archived. On `main` the old `ensure_installed` option no longer exists and `setup()` only accepts `install_dir`. The parser list lives in `lua/plugins/treesitter.lua` (`M.parsers`) and is installed by `require("nvim-treesitter").install(M.parsers)` from the plugin's `config`.
- **render-markdown.nvim is standalone** — was a dependency of codecompanion.nvim; when codecompanion was removed, markdown rendering was lost.
- No AI plugins installed (codeium, codecompanion, copilot all removed 2026-09-02). blink.cmp has no AI source.
- Treesitter-based highlighting and indentation enabled for common filetypes via FileType autocmds — `vim.treesitter.start()` and `vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"`. Parsers install to `~/.local/share/nvim/site/parser` (main's default `install_dir`), queries are symlinks from `~/.local/share/nvim/site/queries/` into the plugin's `runtime/queries/`.
- `lsp_signature.nvim` provides floating signature help.

## Gitignored files

```
coc-settings.json
.luarc.json
lazy-lock.json
.tag
.tags
lua/custom.lua
```
