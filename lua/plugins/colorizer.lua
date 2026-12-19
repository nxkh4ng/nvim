return {
	"catgoose/nvim-colorizer.lua",
	event = "BufReadPre",
	opts = {
		lazy_load = true,
		options = {
			parsers = {
				names = { enable = false },
			},
		},
		filetypes = {
			"*",
			css = {
				parsers = {
					css = true,
					names = { enable = true },
				},
			},
		},
	},
}
