vim.pack.add({ "https://github.com/stevearc/oil.nvim" })
require("oil").setup({
	default_file_explorer = true,
	columns = {
		{ "permissions", highlight = "Grey" },
		{
			"size",
			align = "right",
			highlight = "Aqua",
		},
		{ "mtime", highlight = "Yellow" },
		"icon",
	},
	delete_to_trash = true,

	skip_confirm_for_simple_edits = true,
	lsp_file_methods = {
		enabled = true,

		timeout_ms = 1000,
		autosave_changes = true,
	},
	view_options = {
		show_hidden = true,
	},
})
vim.keymap.set("n", "<leader>o", "<CMD>Oil<CR>")
