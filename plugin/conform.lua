local formatters_by_ft = {
	go = { "gofumpt", "goimports" },
	lua = { "stylua" },
	javascript = { "oxfmt" },
	typescript = { "oxfmt" },
	javascriptreact = { "oxfmt" },
	typescriptreact = { "oxfmt" },
	markdown = { "oxfmt" },
	html = { "oxfmt" },
	css = { "oxfmt" },
	yaml = { "oxfmt" },
}

vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	formatters_by_ft = formatters_by_ft,
	default_format_opts = {
		lsp_format = "fallback",
	},

	format_on_save = { timeout_ms = 500 },
})

vim.keymap.set({ "n", "v" }, "<leader>fm", function()
	require("conform").format({ async = true })
end)
