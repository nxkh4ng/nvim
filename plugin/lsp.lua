vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function()
		vim.keymap.set("n", "df", vim.diagnostic.open_float)
		vim.keymap.set("n", "grn", vim.lsp.buf.rename)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition)
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration)
	end,
})

local servers = {
	lua_ls = {
		on_init = function(client)
			client.server_capabilities.documentFormattingProvider = false

			if client.workspace_folders then
				local path = client.workspace_folders[1].name
				if
					path ~= vim.fn.stdpath("config")
					and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
				then
					return
				end
			end

			local current_settings = client.config.settings

			client.config.settings.Lua = vim.tbl_deep_extend("force", current_settings.Lua, {
				runtime = {
					version = "LuaJIT",
					path = { "lua/?.lua", "lua/?/init.lua" },
				},
				workspace = {
					checkThirdParty = false,
					library = vim.api.nvim_get_runtime_file("", true),
				},
			})
		end,
		---@type lspconfig.settings.lua_ls
		settings = {
			Lua = {
				format = { enable = false },
			},
		},
	},
	gopls = {
		settings = {
			gopls = {
				analyses = {
					shadow = false,
					undeclaredname = true,
					unusedparams = true,

					unusedwrite = true,
					useany = true,
					ST1000 = false,
				},
				directoryFilters = {
					"-**/node_modules",
					"-.git",
					"-**/.cache",
					"-**/vendor",
				},
				usePlaceholders = true,
				staticcheck = true,
				symbolScope = "workspace",
				vulncheck = "Imports",
				codelenses = {
					generate = true,
					regenerate_cgo = true,
					run_govulncheck = true,
					tidy = true,
					upgrade_dependency = true,

					vendor = false,
				},
			},
		},
	},
	emmet_language_server = {},
	html = {},
	cssls = {},
	ts_ls = {},
	tailwindcss = {},
	yamlls = {},

	docker_language_server = {},
}

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
})
require("mason").setup()

for name, server in pairs(servers) do
	vim.lsp.config(name, server)
	vim.lsp.enable(name)
end
