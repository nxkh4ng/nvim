-- Global
vim.g.mapleader      = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

-- Basic
vim.o.number        = true
vim.o.cursorline    = true
vim.o.splitbelow    = true
vim.o.splitright    = true
vim.o.scrolloff     = 10
vim.o.sidescrolloff = 10
vim.o.updatetime    = 200
vim.o.timeoutlen    = 500
vim.o.mouse         = "a"

-- Indentation
vim.o.tabstop     = 4
vim.o.softtabstop = 4
vim.o.shiftwidth  = 4
vim.o.textwidth   = 100
vim.o.expandtab   = true
vim.o.wrap        = false

-- Search
vim.o.ignorecase = true
vim.o.smartcase  = true
vim.o.hlsearch   = false
vim.o.inccommand = "split"

-- File handling
vim.o.autoread = true
vim.o.confirm  = true
vim.o.undofile = true
vim.o.swapfile = false
vim.o.backup   = false
vim.o.undodir  = vim.fn.stdpath("data") .. "/undo"

-- Visual
vim.o.termguicolors = true
vim.o.smoothscroll  = true
vim.o.showmode      = false
vim.o.laststatus    = 3
vim.o.signcolumn    = "yes"
vim.o.winborder     = "single"
vim.o.colorcolumn   = "100"
-- vim.opt.isfname:append("@-@")

-- Highlight when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
    vim.hl.hl_op()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"lua",
		"python",
		"markdown",
		"html",
		"css",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"json",
		"jsonc",
	},
	callback = function()
		vim.opt_local.expandtab   = true
		vim.opt_local.shiftwidth  = 2
		vim.opt_local.tabstop     = 2
		vim.opt_local.softtabstop = 2
	end,
})
