-- Others
vim.keymap.set({ "n", "i", "c" }, "<A-z>", "<nop>")
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")
vim.keymap.set("t", "<C-]>", "<C-\\><C-n>")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<C-x>", ":!")

-- Clear all multicursors in buffer
vim.keymap.set("n", "<leader>mc", function()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end)

-- Center when moving
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")

vim.keymap.set("n", "N", "Nzzzv")

-- Move lines
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Indent
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Split
vim.keymap.set("n", "<C-l>", "<C-w><C-l>")
vim.keymap.set("n", "<C-k>", "<C-w><C-k>")
vim.keymap.set("n", "<C-j>", "<C-w><C-j>")

vim.keymap.set("n", "<C-h>", "<C-w><C-h>")

-- Tabs
vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<cr>")
vim.keymap.set("n", "L", "<cmd>tabnext<cr>")
vim.keymap.set("n", "H", "<cmd>tabprevious<cr>")

-- Open termial below
vim.keymap.set("n", "<leader>tm", function()
	local current_height = vim.api.nvim_win_get_height(0)

	local height_percent = math.floor(current_height * 30 / 100)
	vim.cmd.vnew()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_resize(0, -1, height_percent)
	vim.cmd.term()

	vim.cmd.startinsert()
end)

-- Open terminal vertical right side
vim.keymap.set("n", "<leader>tv", function()
	local current_width = vim.api.nvim_win_get_width(0)
	local width_percent = math.floor(current_width * 30 / 100)
	vim.cmd.vnew()
	vim.api.nvim_win_resize(0, width_percent, -1)
	vim.cmd.term()
	vim.cmd.startinsert()
end)
