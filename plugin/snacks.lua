---@diagnostic disable: undefined-global
vim.pack.add({ "https://github.com/folke/snacks.nvim" })

require("snacks").setup({
	quickfile = { enabled = true },
	bufdelete = { enabled = true },
	indent = {
		enabled = true,
		animate = { enabled = false },
	},
	input = {
		enabled = true,
		win = { backdrop = true },
	},
	picker = {
		enabled = true,
		exclude = { ".git", "node_modules", "bin", "build", "dist", "vendor" },
		win = {
			input = {
				keys = {
					["<A-n>"] = { "list_down", mode = { "i", "n" } },
					["<A-p>"] = { "list_up", mode = { "i", "n" } },
					["<A-N>"] = { "preview_scroll_down", mode = { "i", "n" } },
					["<A-P>"] = { "preview_scroll_up", mode = { "i", "n" } },
				},
			},
		},
	},
})

-- Find
vim.keymap.set("n", "<leader><space>", function()
	Snacks.picker.files({ hidden = true })
end)
vim.keymap.set("n", "<leader>fc", function()
	Snacks.picker.files({
		cwd = vim.fn.stdpath("config"),
		hidden = true,
	})
end)
vim.keymap.set("n", "<leader>e", function()
	Snacks.picker.explorer({ hidden = true })
end)
vim.keymap.set("n", "<leader>fb", function()
	Snacks.picker.buffers()
end)
vim.keymap.set("n", "<leader>bd", function()
	Snacks.bufdelete.other()
end)

-- Search
vim.keymap.set("n", "<leader>/", function()
	Snacks.picker.grep()
end)
vim.keymap.set("v", "<leader>/", function()
	Snacks.picker.grep_word()
end)
vim.keymap.set("n", "<leader>sh", function()
	Snacks.picker.help()
end)
vim.keymap.set("n", "<leader>sH", function()
	Snacks.picker.highlights()
end)
vim.keymap.set("n", "<leader>sk", function()
	Snacks.picker.keymaps({ layout = "vscode" })
end)
vim.keymap.set("n", "<leader>sd", function()
	Snacks.picker.diagnostics()
end)
vim.keymap.set("n", "<leader>sc", function()
	Snacks.picker.colorschemes()
end)

-- LSP
vim.keymap.set("n", "grr", function()
	Snacks.picker.lsp_references()
end)
vim.keymap.set("n", "gri", function()
	Snacks.picker.lsp_implementations()
end)
vim.keymap.set("n", "grt", function()
	Snacks.picker.lsp_type_definitions()
end)
vim.keymap.set("n", "g0", function()
	Snacks.picker.lsp_symbols()
end)
vim.keymap.set("n", "<leader>sS", function()
	Snacks.picker.lsp_workspace_symbols()
end)

-- Git
vim.keymap.set("n", "<leader>lg", function()
	Snacks.lazygit.open()
end)
vim.keymap.set("n", "<leader>gs", function()
	Snacks.picker.git_status()
end)
vim.keymap.set("n", "<leader>gi", function()
	Snacks.picker.gh_issue()
end)

-- Github CLI
vim.keymap.set("n", "<leader>gI", function()
	Snacks.picker.gh_issue({ state = "all" })
end)
vim.keymap.set("n", "<leader>gp", function()
	Snacks.picker.gh_pr()
end)
vim.keymap.set("n", "<leader>gP", function()
	Snacks.picker.gh_pr({ state = "all" })
end)
