local map = vim.keymap.set

-- Others
map({ "n", "i", "c" }, "<A-z>", "<nop>")
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("t", "<C-]>", "<C-\\><C-n>")

map("n", "J", "mzJ`z")
map("v", "<leader>y", '"+y')
map("n", "<C-x>", ":!")

-- Clear all multicursors in buffer
map("n", "<leader>mc", function()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end)

-- Center when moving
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Move lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Indent
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Split
map("n", "<C-l>", "<C-w><C-l>")
map("n", "<C-k>", "<C-w><C-k>")
map("n", "<C-j>", "<C-w><C-j>")
map("n", "<C-h>", "<C-w><C-h>")

-- Tabs
map("n", "<leader>tn", "<cmd>tabnew<cr>")
map("n", "L", "<cmd>tabnext<cr>")
map("n", "H", "<cmd>tabprevious<cr>")

-- Open termial below
map("n", "<leader>tm", function()
	local current_height = vim.api.nvim_win_get_height(0)
	local height_percent = math.floor(current_height * 30 / 100)
	vim.cmd.vnew()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_resize(0, -1, height_percent)
	vim.cmd.term()
	vim.cmd.startinsert()
end)

-- Open terminal vertical right side
map("n", "<leader>tv", function()
	local current_width = vim.api.nvim_win_get_width(0)
	local width_percent = math.floor(current_width * 30 / 100)
	vim.cmd.vnew()
	vim.api.nvim_win_resize(0, width_percent, -1)
	vim.cmd.term()
	vim.cmd.startinsert()
end)
