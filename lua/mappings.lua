-- n, v, i, t = mode names
--
-- Every mapping carries a `desc` so which-key can show what it does; the
-- entries under `spec` in lua/plugins/whichkey.lua only cover group labels and
-- mappings that come from vimscript plugins (no `desc` to read there).

local M = {}

M.general_mapping = function()
	vim.keymap.set("i", "jk", "<ESC>", { desc = "Escape insert mode" })
	-- go to  beginning and end
	vim.keymap.set("i", "<C-b>", "<ESC>^i", { desc = "Line start (insert)" })
	vim.keymap.set("i", "<C-e>", "<End>", { desc = "Line end (insert)" })

	-- navigate within insert mode
	vim.keymap.set("i", "<C-h>", "<Left>", { desc = "Move left (insert)" })
	vim.keymap.set("i", "<C-l>", "<Right>", { desc = "Move right (insert)" })
	vim.keymap.set("i", "<C-j>", "<Down>", { desc = "Move down (insert)" })
	vim.keymap.set("i", "<C-k>", "<Up>", { desc = "Move up (insert)" })

	vim.keymap.set("n", "<Esc>", ":noh <CR>", { desc = "Clear search highlight" })

	-- switch between windows
	vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
	vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })
	vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })
	vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
	-- switch buffers
	vim.keymap.set("n", "<S-j>", "<cmd> bprevious <CR>", { desc = "Previous buffer" })
	vim.keymap.set("n", "<S-k>", "<cmd> bnext <CR>", { desc = "Next buffer" })
	-- switch tabs

	-- save
	vim.keymap.set("n", "<C-s>", "<cmd> w <CR>", { desc = "Save file" })
	vim.keymap.set("n", "ss", "<cmd> w <CR>", { desc = "Save file" })
	vim.keymap.set("n", "sa", "<cmd> wa <CR>", { desc = "Save all files" })
	-- Copy whole file
	vim.keymap.set("n", "<C-c>", "<cmd> %y+ <CR>", { desc = "Copy whole file" })
	-- toggle line numbers
	vim.keymap.set("n", "<leader>n", "<cmd> set nu! <CR>", { desc = "Toggle line numbers" })
	-- toggle relative line numbers
	vim.keymap.set("n", "<leader>N", "<cmd> set rnu! <CR>", { desc = "Toggle relative line numbers" })
	vim.keymap.set(
		{ "n", "x" },
		"j",
		'v:count || mode(1)[0:1] == "no" ? "j" : "gj"',
		{ expr = true, desc = "Move down (display line)" }
	)
	vim.keymap.set(
		{ "n", "x" },
		"k",
		'v:count || mode(1)[0:1] == "no" ? "k" : "gk"',
		{ expr = true, desc = "Move up (display line)" }
	)
	vim.keymap.set(
		{ "n", "v" },
		"<Up>",
		'v:count || mode(1)[0:1] == "no" ? "k" : "gk"',
		{ expr = true, desc = "Move up (display line)" }
	)
	vim.keymap.set(
		{ "n", "v" },
		"<Down>",
		'v:count || mode(1)[0:1] == "no" ? "j" : "gj"',
		{ expr = true, desc = "Move down (display line)" }
	)

	-- new buffer
	vim.keymap.set("n", "<leader>bn", "<cmd> enew <CR>", { desc = "New buffer" })

	vim.keymap.set(
		"t",
		"<C-x>",
		vim.api.nvim_replace_termcodes("<C-\\><C-N>", true, true, true),
		{ desc = "Leave terminal mode" }
	)

	-- Don't copy the replaced text after pasting in visual mode
	vim.keymap.set("x", "p", 'p:let @+=@0<CR>:let @"=@0<CR>', { silent = true, desc = "Paste without yanking" })

	vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
	vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })
end

M.lspconfig = function(bufnr)
	local function map(mode, l, r, opts)
		opts = opts or {}
		opts.buf = bufnr
		vim.keymap.set(mode, l, r, opts)
	end
	map({ "n" }, "gD", function()
		vim.lsp.buf.declaration()
	end, { desc = "Go to declaration" })
	map({ "n" }, "gd", function()
		vim.lsp.buf.definition()
	end, { desc = "Go to definition" })
	map({ "n" }, "<leader>H", function()
		vim.lsp.buf.hover()
	end, { desc = "Hover" })
	map({ "n" }, "gi", function()
		vim.lsp.buf.implementation()
	end, { desc = "Go to implementation" })
	map({ "n" }, "<leader>ls", function()
		vim.lsp.buf.signature_help()
	end, { desc = "Signature help" })
	map({ "n" }, "<leader>D", function()
		vim.lsp.buf.type_definition()
	end, { desc = "Type definition" })
	map({ "n" }, "<leader>A", function()
		vim.lsp.buf.code_action()
	end, { desc = "Code action" })
	map({ "n" }, "[e", function()
		vim.diagnostic.jump({ count = -1 })
	end, { desc = "Previous diagnostic" })
	map({ "n" }, "]e", function()
		vim.diagnostic.jump({ count = 1 })
	end, { desc = "Next diagnostic" })
	map({ "n" }, "<leader>dl", function()
		vim.diagnostic.setloclist()
	end, { desc = "Diagnostics to loclist" })
	map({ "n" }, "<leader>wl", function()
		print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
	end, { desc = "List workspace folders" })
	map({ "n" }, "<leader>wr", function()
		vim.lsp.buf.remove_workspace_folder()
	end, { desc = "Remove workspace folder" })
	map({ "n" }, "<leader>wa", function()
		vim.lsp.buf.add_workspace_folder()
	end, { desc = "Add workspace folder" })
	map({ "n" }, "<leader>rn", function()
		vim.lsp.buf.rename()
	end, { desc = "Rename symbol" })
	map({ "n" }, "<leader>fm", function()
		vim.lsp.buf.format({ async = true })
	end, { desc = "Format buffer" })
	map({ "v" }, "<leader>fm", function()
		vim.lsp.buf.format({
			async = true,
			range = {
				["start"] = vim.api.nvim_buf_get_mark(0, "<"),
				["end"] = vim.api.nvim_buf_get_mark(0, ">"),
			},
		})
	end, { desc = "Format selection" })
end

M.nvimtree = function()
	vim.keymap.set({ "n" }, "<C-e>", "<cmd> NvimTreeToggle <CR>", { desc = "Toggle file tree" })
end

M.telescope = function()
	-- find
	vim.keymap.set("n", "<leader>ff", "<cmd> Telescope find_files <CR>", { desc = "Find files" })
	vim.keymap.set("n", "<leader>fa", "<cmd> Telescope find_files follow=true no_ignore=true hidden=true <CR>", {
		desc = "Find files (all)",
	})
	vim.keymap.set("n", "<leader>fr", "<cmd> Telescope live_grep <CR>", { desc = "Live grep" })
	vim.keymap.set("n", "<leader>fw", "<cmd> Telescope grep_string <CR>", { desc = "Grep word under cursor" })
	vim.keymap.set("n", "<leader>fb", "<cmd> Telescope buffers <CR>", { desc = "Buffers" })
	vim.keymap.set("n", "<leader>fh", "<cmd> Telescope help_tags <CR>", { desc = "Help tags" })
	vim.keymap.set("n", "<leader>fo", "<cmd> Telescope oldfiles <CR>", { desc = "Old files" })
	vim.keymap.set(
		"n",
		"<leader>fz",
		"<cmd> Telescope current_buffer_fuzzy_find <CR>",
		{ desc = "Fuzzy find in buffer" }
	)

	-- lsp
	vim.keymap.set("n", "<leader>fs", "<cmd> Telescope lsp_document_symbols <CR>", { desc = "Document symbols" })
	vim.keymap.set("n", "gr", "<cmd> Telescope lsp_references <CR>", { desc = "LSP references" })
	vim.keymap.set("n", "<leader>fd", "<cmd> Telescope diagnostics <CR>", { desc = "Diagnostics" })
	vim.keymap.set("n", "<leader>gi", "<cmd> Telescope lsp_incoming_calls <CR>", { desc = "Incoming calls" })
	vim.keymap.set("n", "<leader>go", "<cmd> Telescope lsp_outgoing_calls <CR>", { desc = "Outgoing calls" })

	-- git
	vim.keymap.set("n", "<leader>gc", "<cmd> Telescope git_commits <CR>", { desc = "Git commits" })
	vim.keymap.set("n", "<leader>gt", "<cmd> Telescope git_status <CR>", { desc = "Git status" })
end

M.nvterm = function()
	vim.keymap.set({ "t", "n" }, "<A-i>", function()
		require("nvterm.terminal").toggle("float")
	end, { desc = "Toggle floating terminal" })
	vim.keymap.set({ "t", "n" }, "<A-h>", function()
		require("nvterm.terminal").toggle("horizontal")
	end, { desc = "Toggle horizontal terminal" })
	vim.keymap.set({ "t", "n" }, "<A-v>", function()
		require("nvterm.terminal").toggle("vertical")
	end, { desc = "Toggle vertical terminal" })
end

M.whichkey = function()
	vim.keymap.set({ "n" }, "<leader>wk", function()
		local input = vim.fn.input("WhichKey: ")
		vim.cmd("WhichKey " .. input)
	end, { desc = "WhichKey: query prefix" })
	vim.keymap.set({ "n" }, "<leader>wK", function()
		vim.cmd("WhichKey")
	end, { desc = "WhichKey: show mappings" })
end

-- TODO : key conflict
M.blankline = function()
	vim.keymap.set({ "n" }, "<leader>[[", function()
		local bufnr = vim.api.nvim_get_current_buf()
		-- indent-blankline v3: get_scope() moved to ibl.scope.get(bufnr, config)
		local scope = require("ibl.scope").get(bufnr, require("ibl.config").get_config(bufnr))
		if scope then
			vim.api.nvim_win_set_cursor(vim.api.nvim_get_current_win(), { scope:start() + 1, 0 })
			vim.cmd([[normal! _]])
		end
	end, { desc = "Jump to indent scope start" })
end

M.gitsigns = function(bufnr)
	local function map(mode, l, r, opts)
		opts = opts or {}
		opts.buf = bufnr
		vim.keymap.set(mode, l, r, opts)
	end
	-- Navigation through hunks
	map({ "n" }, "[c", function()
		if vim.wo.diff then
			return "[c"
		end
		vim.schedule(function()
			require("gitsigns").prev_hunk()
		end)
		return "<Ignore>"
	end, { expr = true, desc = "Previous hunk" })
	map({ "n" }, "]c", function()
		if vim.wo.diff then
			return "]c"
		end
		vim.schedule(function()
			require("gitsigns").next_hunk()
		end)
		return "<Ignore>"
	end, { expr = true, desc = "Next hunk" })
	-- Actions
	map({ "n" }, "<leader>hp", function()
		require("gitsigns").preview_hunk()
	end, { desc = "Preview hunk" })
	map({ "n" }, "<leader>hr", function()
		require("gitsigns").reset_hunk()
	end, { desc = "Reset hunk" })
	map({ "n" }, "<leader>gb", function()
		package.loaded.gitsigns.blame_line()
	end, { desc = "Blame line" })
	map({ "n" }, "<leader>gd", function()
		require("gitsigns").toggle_deleted()
	end, { desc = "Toggle deleted lines" })
end
M.hop = function()
	local hop = require("hop")

	vim.keymap.set("n", "<leader><leader>w", function()
		hop.hint_words()
	end, { remap = true, desc = "Hop to word" })

	vim.keymap.set("n", "<leader><leader>p", function()
		hop.hint_patterns()
	end, { remap = true, desc = "Hop to pattern" })
end

M.bufferline = function()
	vim.keymap.set("n", "<leader>bp", "<cmd> BufferLinePick <CR>", { silent = true, desc = "Pick buffer" })
	vim.keymap.set(
		"n",
		"<leader>bc",
		"<cmd> BufferLinePickClose <CR>",
		{ silent = true, desc = "Pick buffer to close" }
	)
end

M.cscope = function()
	vim.cmd('nmap <C-\\>s :Cscope find s <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>g :Cscope find g <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>c :Cscope find c <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>t :Cscope find t <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>e :Cscope find e <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>f :Cscope find f <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>i :Cscope find i <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>d :Cscope find d <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd('nmap <C-\\>a :Cscope find a <C-R>=expand("<cword>")<CR><CR>')
	vim.cmd("nmap <C-\\>b :Cscope build <CR><CR>")
end

return M
