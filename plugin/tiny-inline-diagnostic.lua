vim.pack.add({ "https://github.com/rachartier/tiny-inline-diagnostic.nvim" })

require("tiny-inline-diagnostic").setup({
	preset = "powerline",
	transparent_bg = false,
	transparent_cursor = true,
	options = {
		multilines = {
			enabled = true,
			always_show = true,
		},
	},
})
