vim.pack.add({ "https://github.com/rachartier/tiny-code-action.nvim" })

require("tiny-code-action").setup({
	backend = "vim",
})

vim.keymap.set({ "n", "x" }, "g.", function()
	require("tiny-code-action").code_action()
end)
