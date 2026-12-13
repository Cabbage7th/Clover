-- which-key v3 options.
-- The v2-only keys were removed upstream in v3:
--   * popup_mappings: scroll_down/scroll_up already default to <c-d>/<c-u>
--   * hidden: v3 cleans up mapping descriptions itself (see opts.replace)
--   * triggers_blacklist: v3 only triggers in n/x/s/o modes by default
--   * window: renamed to win
--
-- Descriptions for our own mappings live next to the mappings themselves
-- (lua/mappings.lua, opencode.lua, the refactoring `keys` spec, ...). The spec
-- below only adds what cannot come from there:
--   * group labels, so a prefix shows as "+Find" instead of a bare key
--   * descriptions for mappings created by vimscript plugins, which have no
--     `desc` to read (NERDCommenter, cscope, conflict-marker, highlighter,
--     tabular)
local options = {

	icons = {
		breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
		separator = "  ", -- symbol used between a key and it's label
		group = "+", -- symbol prepended to a group
	},

	layout = {
		spacing = 6, -- spacing between columns
	},

	win = {
		border = "none", -- none/single/double/shadow
	},

	spec = {
		-- groups. `<leader>r` (+refactor) is declared by refactoring.nvim's
		-- lazy `keys` spec, next to the mappings it describes.
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>b", group = "Buffer" },
		{ "<leader>c", group = "Comment" },
		{ "<leader>d", group = "Diagnostics" },
		{ "<leader>h", group = "Hunk" },
		{ "<leader>w", group = "Workspace" },
		{ "<leader>a", group = "Align" },
		{ "<leader>l", group = "LSP" },
		{ "<leader>t", group = "Toggle" },
		{ "<leader>[", group = "Indent" },
		{ "<leader><leader>", group = "Hop" },

		-- NERDCommenter: <Plug> mappings, nothing to read a description from
		{ "<leader>c<space>", desc = "Toggle comment", mode = { "n", "x" } },
		{ "<leader>cc", desc = "Comment lines", mode = { "n", "x" } },
		{ "<leader>cu", desc = "Uncomment lines", mode = { "n", "x" } },
		{ "<leader>ci", desc = "Invert comments", mode = { "n", "x" } },
		{ "<leader>cn", desc = "Nested comment", mode = { "n", "x" } },
		{ "<leader>cs", desc = "Sexy comment", mode = { "n", "x" } },
		{ "<leader>cy", desc = "Yank and comment", mode = { "n", "x" } },
		{ "<leader>cl", desc = "Align comment left", mode = { "n", "x" } },
		{ "<leader>cb", desc = "Align comment both", mode = { "n", "x" } },
		{ "<leader>cm", desc = "Minimal comment", mode = { "n", "x" } },
		{ "<leader>ca", desc = "Switch comment delimiters" },
		{ "<leader>cA", desc = "Append comment at end of line" },
		{ "<leader>c$", desc = "Comment to end of line" },

		-- cscope, mapped with :nmap in lua/mappings.lua M.cscope
		{ "<C-\\>s", desc = "Cscope: find symbol" },
		{ "<C-\\>g", desc = "Cscope: find global definition" },
		{ "<C-\\>c", desc = "Cscope: find callers" },
		{ "<C-\\>t", desc = "Cscope: find text" },
		{ "<C-\\>e", desc = "Cscope: grep pattern" },
		{ "<C-\\>f", desc = "Cscope: find file" },
		{ "<C-\\>i", desc = "Cscope: find files including this one" },
		{ "<C-\\>d", desc = "Cscope: find functions called by this one" },
		{ "<C-\\>a", desc = "Cscope: find assignments" },
		{ "<C-\\>b", desc = "Cscope: build database" },

		-- conflict-marker.vim / vim-highlighter / tabular, mapped with :nmap in
		-- lua/plugins/init.lua
		{ "[x", desc = "Previous conflict marker" },
		{ "]x", desc = "Next conflict marker" },
		{ "[h", desc = "Previous highlight" },
		{ "]h", desc = "Next highlight" },
		{ "<leader>a=", desc = "Align on =", mode = { "n", "x" } },
		{ "<leader>a:", desc = "Align on :", mode = { "n", "x" } },
	},
}

return options
