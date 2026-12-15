-- https://github.com/petertriho/nvim-scrollbar
-- Extensible Neovim Scrollbar

return {
	"petertriho/nvim-scrollbar",

	event = { "BufReadPost", "BufNewFile" },

	dependencies = {
		{
			"lewis6991/gitsigns.nvim",
			opts = {},
		},
	},

	opts = {
		providers = {
			cursor = false,
			diagnostic = true,
			search = true,
			gitsigns = true,
		},

		scrollbar = {
			preset = "minimal",
			autohide = true,
		},

		marks = {
			Search = {
				priority = 10,
				highlight = "Search",
			},
			Misc = {
				priority = 5,
			},
		},
	},
}
