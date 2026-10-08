return {
	"mfussenegger/nvim-lint",
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			javascript = { "oxlint" },
			typescript = { "oxlint" },
			javascriptreact = { "oxlint" },
			typescriptreact = { "oxlint" },
			go = { "golangcilint" },
		}

		local known_os = {
			windows = true,
			linux = true,
			darwin = true,
			freebsd = true,
			netbsd = true,
			openbsd = true,
			js = true,
			wasip1 = true,
			android = true,
			ios = true,
		}

		local function goos_from_name(bufnr)
			local base = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":t:r")
			base = base:gsub("_test$", "")
			local os_name = base:match("_(%a+)$") or base:match("_(%a+)_%w+$")
			if os_name and known_os[os_name] then
				return os_name
			end
			return nil
		end

		vim.api.nvim_create_autocmd("BufWritePost", {
			group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
			callback = function(ev)
				if vim.bo[ev.buf].filetype == "go" then
					local goos = goos_from_name(ev.buf)
					lint.linters.golangcilint.env = goos and vim.tbl_extend("force", vim.fn.environ(), { GOOS = goos })
						or nil
				end
				lint.try_lint()
			end,
		})
	end,
}
