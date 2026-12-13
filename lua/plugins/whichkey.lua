-- which-key v3 options.
-- The v2-only keys were removed upstream in v3:
--   * popup_mappings: scroll_down/scroll_up already default to <c-d>/<c-u>
--   * hidden: v3 cleans up mapping descriptions itself (see opts.replace)
--   * triggers_blacklist: v3 only triggers in n/x/s/o modes by default
--   * window: renamed to win
local options = {

	icons = {
		breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
		separator = "  ", -- symbol used between a key and it's label
		group = "+", -- symbol prepended to a group
	},

	layout = {
		spacing = 6, -- spacing between columns
	},

	win = {
		border = "none", -- none/single/double/shadow
	},
}

return options
