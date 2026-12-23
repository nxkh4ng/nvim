require("config.options")
require("config.keymaps")
require("vim._core.ui2").enable()

vim.api.nvim_create_user_command("Pack", function()
	vim.cmd("lua vim.pack.update(nil, { offline = true })")
end, {})
