local linters_by_ft = {
	javascript = { "oxlint" },

	typescript = { "oxlint" },
	javascriptreact = { "oxlint" },
	typescriptreact = { "oxlint" },

	go = { "golangcilint" },
}

vim.pack.add({ "https://github.com/mfussenegger/nvim-lint" })
require("lint").linters_by_ft = linters_by_ft

vim.api.nvim_create_autocmd("BufWritePost", {
	group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
	callback = function()
		require("lint").try_lint()
	end,
})
