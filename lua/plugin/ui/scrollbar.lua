-- https://github.com/petertriho/nvim-scrollbar
-- Extensible Neovim Scrollbar

return {
	"petertriho/nvim-scrollbar",
	event = { "BufReadPost", "BufNewFile" },
	dependencies = {
		-- https://github.com/lewis6991/gitsigns.nvim
		-- Git integration for buffers
		"lewis6991/gitsigns.nvim",
	},
	opts = {
		-- Diagnostics and native search are enabled by default.
		providers = {
			cursor = false,
			gitsigns = true,
		},
		scrollbar = {
			preset = "minimal",
			autohide = true,
			-- Overlay marks on the thumb without adding a track or a second column.
			layout = { columns = { { "thumb", "marks" } } },
		},
		-- Lower numbers win when multiple marks share a row.
		marks = {
			Search = { priority = 10 },
			Misc = { priority = 5 },
		},
	},
}
