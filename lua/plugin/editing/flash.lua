-- https://github.com/folke/flash.nvim
-- Navigate your code with search labels, enhanced character motions and Treesitter integration

return {
	"folke/flash.nvim",
	event = "VeryLazy",
	opts = {
		search = { mode = "fuzzy" },
		label = {
			reuse = "all",
			rainbow = { enabled = true, shade = 8 },
		},
		modes = {
			-- Reserve T for Tree-sitter selection and ; for the command line.
			char = { keys = { "f", "F", "t", "," } },
		},
	},
	keys = {
		{
			"T",
			function()
				require("flash").treesitter()
			end,
			mode = { "n", "o", "x" },
			desc = "Select a Tree-sitter node",
		},
		{
			"/",
			function()
				require("flash").treesitter_search()
			end,
			-- Keep native / search in Normal mode.
			mode = { "o", "x" },
			desc = "Search for a Tree-sitter node",
		},
	},
}
