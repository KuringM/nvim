-- https://github.com/shellRaining/hlchunk.nvim
-- This is the lua implementation of nvim-hlchunk, you can use this neovim plugin to highlight your indent line and the current chunk (context) your cursor stayed

return {
	"shellRaining/hlchunk.nvim",
	ft = { "lua", "python", "sh" },
	opts = {
		chunk = {
			enable = true,
			style = { { fg = "#806d9c" } },
		},
		indent = {
			enable = true,
			use_treesitter = true,
			chars = { "│", "¦", "┆", "┊" },
			-- Follow the active theme without copying its color at startup.
			style = { { link = "Whitespace" } },
		},
		line_num = {
			enable = true,
			use_treesitter = true,
		},
	},
}
