-- opencode.nvim v2 only talks to OpenCode's background service and no longer
-- opens a TUI window by itself, so keep one embedded OpenCode TUI around and
-- show it whenever a prompt is sent from Neovim.
local M = {}

local tui_buf

local function tui_find()
	if tui_buf and vim.api.nvim_buf_is_valid(tui_buf) then
		local win = vim.fn.bufwinid(tui_buf)
		if win ~= -1 then
			return win
		end
	end
	return nil
end

---Open the embedded OpenCode TUI without moving focus.
---Reuses the existing terminal job when the window was only hidden.
---@return integer win
function M.open_tui()
	local win = tui_find()
	if win then
		return win
	end
	local prev = vim.api.nvim_get_current_win()
	if tui_buf and vim.api.nvim_buf_is_valid(tui_buf) then
		vim.cmd("botright vsplit | buffer " .. tui_buf)
	else
		vim.cmd("botright vsplit term://opencode")
		tui_buf = vim.api.nvim_get_current_buf()
	end
	win = vim.api.nvim_get_current_win()
	vim.api.nvim_set_current_win(prev)
	return win
end

---Show/hide the embedded OpenCode TUI, focusing it when opening.
function M.toggle_tui()
	local win = tui_find()
	if win then
		vim.api.nvim_win_hide(win)
		return
	end
	win = M.open_tui()
	vim.api.nvim_set_current_win(win)
	vim.cmd("startinsert")
end

---Wrap `opencode.operator()` so the TUI is shown even when the prompt fails,
---e.g. when the current directory has no OpenCode session yet.
---@param prompt string
---@return string
function M.operator(prompt)
	local result = require("opencode").operator(prompt)
	local operatorfunc = _G.opencode_prompt_operator
	_G.opencode_prompt_operator = function(kind)
		operatorfunc(kind)
		vim.schedule(M.open_tui)
	end
	return result
end

function M.setup()
	vim.keymap.set({ "n", "x" }, "<C-a>", function()
		M.open_tui()
		require("opencode").ask("@this: ")
	end, { desc = "Ask OpenCode" })
	vim.keymap.set({ "n", "x" }, "<C-x>", function()
		M.open_tui()
		require("opencode").select()
	end, { desc = "Select OpenCode" })
	vim.keymap.set({ "n", "x" }, "go", function() return M.operator("@this ") end, { desc = "Append range to OpenCode", expr = true })
	vim.keymap.set({ "n" }, "goo", function() return M.operator("@this ") .. "_" end, { desc = "Append line to OpenCode", expr = true })
	vim.keymap.set({ "n" }, "<S-C-u>", function() require("opencode").command("session.half.page.up") end, { desc = "Scroll OpenCode up" })
	vim.keymap.set({ "n" }, "<S-C-d>", function() require("opencode").command("session.half.page.down") end, { desc = "Scroll OpenCode down" })
	vim.keymap.set({ "n", "t" }, "<C-.>", M.toggle_tui, { desc = "Toggle OpenCode TUI" })

	vim.api.nvim_create_autocmd("TermClose", {
		callback = function(args)
			if args.buf == tui_buf then
				tui_buf = nil
			end
		end,
	})
	vim.api.nvim_create_autocmd("User", {
		pattern = "OpencodeEvent:session.execution.started",
		callback = function()
			M.open_tui()
		end,
	})
end

return M
