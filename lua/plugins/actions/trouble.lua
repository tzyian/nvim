return {
	"folke/trouble.nvim",
	lazy = true,
	opts = {}, -- for default options, refer to the configuration section for custom setup.
	cmd = "Trouble",
	keys = {

		{
			"<leader>qq",
			"<cmd>Trouble diagnostics toggle<cr>",
			desc = "Diagnostics (Trouble)",
		},
		{
			"<leader>qQ",
			"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
			desc = "Buffer Diagnostics (Trouble)",
		},
		{
			"<leader>o",
			"<cmd>Trouble symbols toggle focus=false<cr>",
			desc = "Symbols (Trouble)",
		},

		{
			"<leader>qs",
			"<cmd>Trouble symbols toggle focus=false<cr>",
			desc = "Symbols (Trouble)",
		},
		{
			"<leader>ql",
			"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
			desc = "LSP Definitions / references / ... (Trouble)",
		},
		{
			"<leader>qL",
			"<cmd>Trouble loclist toggle<cr>",
			desc = "Location List (Trouble)",
		},
		{
			"<leader>qf",
			"<cmd>Trouble qflist toggle<cr>",
			desc = "Quickfix List (Trouble)",
		},
		{
			"<leader>qt",
			"<cmd>Trouble todo<cr>",
			desc = "Todo Comments (Trouble)",
		},
		{
			"<leader>qa",
			function()
				vim.fn.setqflist({
					{ filename = vim.fn.expand("%:p"), lnum = vim.fn.line("."), text = vim.fn.getline(".") }
				}, "a")
				pcall(vim.cmd, "Trouble refresh")
			end,
			mode = "n",
			desc = "Add line to quickfix"
		},
		{
			"<leader>qa",
			function()
				local bufnr = vim.api.nvim_get_current_buf()
				local first = vim.fn.line("'<")
				local last = vim.fn.line("'>")
				local filename = vim.api.nvim_buf_get_name(bufnr)
				local lines = vim.api.nvim_buf_get_lines(bufnr, first - 1, last, false)
				local items = {}
				for offset, line in ipairs(lines) do
					items[offset] = { bufnr = bufnr, filename = filename, lnum = first + offset - 1, text = line }
				end
				vim.fn.setqflist(items, "a")
				pcall(vim.cmd, "Trouble refresh")
			end,
			mode = "v",
			desc = "Add selected lines to quickfix"
		},


		{
			"<leader>qc",
			function()
				vim.fn.setqflist({}, "r")
				pcall(vim.cmd, "Trouble refresh")
			end,
			desc = "Clear quickfix"
		}
	},

}
