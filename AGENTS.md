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
| `lua/mappings.lua` | All keybinding definitions, exported as functions called by plugin inits |
| `lua/icons.lua` | Nerd Font icon tables for LSP kinds, devicons, statusline |
| `lua/custom.lua` | **Gitignored** — local/personal overrides (e.g. beancount path) |
| `lua/plugins/init.lua` | Master plugin list passed to `lazy.setup()` |
| `lua/plugins/*.lua` | Per-plugin configuration modules |

## Conventions agents would miss

- **Leader key is `,`** (comma), not space. All `<leader>` mappings assume this.
- **Hard tabs** — `expandtab = false`, `tabstop = 4`. Do not convert to spaces.
- `lua/custom.lua` is gitignored. Never edit it for tracked changes; it holds machine-local paths.
- `lazy-lock.json` is gitignored. Do not commit lock file changes.
- Mappings are defined in `lua/mappings.lua` as exported functions (`M.lspconfig`, `M.telescope`, etc.), then called from plugin `init` or `config` callbacks. Follow this pattern when adding new keybindings.
- Plugin configs live in separate files under `lua/plugins/` and are referenced via `opts = function() return require("plugins.foo") end`. Do not inline large configs in `plugins/init.lua`.

## LSP & formatting

- LSP servers are managed by **mason.nvim + mason-lspconfig.nvim** with `automatic_enable = true`. Add new servers to `ensure_installed` in `lua/plugins/mason.lua` — no second registration step needed.
- Formatting via **none-ls.nvim** (null-ls) with `stylua`, `prettier` (html/markdown/css only), `clang-format`. Sources configured in `lua/plugins/none_ls.lua`.
- Custom command `:MasonInstallAll` installs null-ls formatters listed in `null_ls_install_list` in mason.lua.
- Custom command `:IndentToggle` switches between tab/space indentation.

## Completion

Uses **blink.cmp** (not nvim-cmp). Config in `lua/plugins/blink.lua`.

## Theme

Default is `github_dark` with `dark` background. Set via `vim.g.theme` / `vim.g.background` in `lua/config.lua`. Multiple colorschemes are installed; change these globals to switch.

## Gitignored files

```
coc-settings.json
.luarc.json
lazy-lock.json
.tag
.tags
lua/custom.lua
```

## Editing guidance

- When adding a new plugin: add entry to `lua/plugins/init.lua`, create `lua/plugins/<name>.lua` for config, add mappings to `lua/mappings.lua`.
- When adding an LSP server: add to `ensure_installed` in `mason.lua` — `automatic_enable = true` handles the rest.
