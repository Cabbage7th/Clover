-- nvim-treesitter (main branch) parser list.
--
-- The master branch's `ensure_installed` option no longer exists on main:
-- parsers are installed with `require("nvim-treesitter").install(list)`,
-- which is a no-op for parsers that are already installed.
local M = {}

M.parsers = {
	"vim",
	"lua",

	"html",
	"css",
	"javascript",
	"typescript",
	"tsx",

	"c",
	"cpp",
	"python",
	"bash",
	"diff",

	"json",
	"yaml",
	"markdown",
	"markdown_inline",

	"make",
	"cmake",
	"gitcommit",
	"beancount",
}

-- Runs asynchronously and must never block or break startup (it needs curl,
-- a C compiler and network access).
function M.install()
	local ok, err = pcall(function()
		require("nvim-treesitter").install(M.parsers)
	end)
	if not ok then
		vim.notify(
			("nvim-treesitter: parser install failed\n%s"):format(err),
			vim.log.levels.WARN,
			{ title = "nvim-treesitter" }
		)
	end
end

return M
