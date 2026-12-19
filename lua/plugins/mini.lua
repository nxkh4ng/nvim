return {
	"nvim-mini/mini.nvim",
	version = "*",
	config = function()
		local mini_surround  = require("mini.surround")
		local mini_splitjoin = require("mini.splitjoin")
		local mini_pairs     = require("mini.pairs")
		local mini_ai        = require("mini.ai")
		local mini_diff      = require("mini.diff")
		local mini_align     = require("mini.align")

		mini_surround.setup({
			mappings = {
				add     = "sa", -- in NORMAL and VISUAL mode
				delete  = "sd",
				replace = "sr",
			},
		})

		mini_splitjoin.setup({
			mappings = {
				toggle = "",
				split  = "S",
			},
		})

		mini_diff.setup({
			view = {
				style    = "sign",
				signs    = { add = "┃", change = "┃", delete = "┃" },
				priority = 199,
			},
			mappings = {
				-- Apply hunks inside a visual/operator region
				apply = "gh",

				-- Reset hunks inside a visual/operator region
				reset = "gH",

				-- Hunk range textobject to be used inside operator
				-- Works also in Visual mode if mapping differs from apply and reset
				textobject = "gh",

				-- Go to hunk range in corresponding direction
        goto_first = "[H",
        goto_prev  = "[h",
        goto_next  = "]h",
        goto_last  = "]H",
			},
		})
		vim.keymap.set("n", "<leader>hp", function()
			mini_diff.toggle_overlay()
		end)

		mini_align.setup({
			mappings = {
				start              = "ga",
				start_with_preview = "gA",
			},
		})

		mini_pairs.setup()
		mini_ai.setup()
	end,
}
