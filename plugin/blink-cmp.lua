vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<A-m>"] = { "show", "show_documentation", "hide_documentation" },
		["<A-y>"] = { "accept" },

		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },

		["<A-n>"] = { "select_next", "fallback_to_mappings" },
		["<A-p>"] = { "select_prev", "fallback_to_mappings" },

		["<A-N>"] = { "scroll_documentation_down", "fallback" },
		["<A-P>"] = { "scroll_documentation_up", "fallback" },
	},
	appearance = { nerd_font_variant = "normal" },
	completion = {
		menu = { border = "solid" },
		documentation = {
			window = { border = "solid" },

			auto_show = false,
		},
	},

	sources = {

		default = { "lsp", "path", "snippets", "buffer" },
	},

	fuzzy = { implementation = "lua" },
	signature = { enabled = true },
})
