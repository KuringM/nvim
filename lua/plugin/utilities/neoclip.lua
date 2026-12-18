-- https://github.com/AckslD/nvim-neoclip.lua
-- Clipboard manager neovim plugin with telescope integration

return {
	"AckslD/nvim-neoclip.lua",
	-- Capture yanks before the picker is opened for the first time.
	lazy = false,
	main = "neoclip",
	dependencies = {
		-- https://github.com/nvim-telescope/telescope.nvim
		-- Find, Filter, Preview, Pick. All lua, all the time.
		"nvim-telescope/telescope.nvim",

		-- https://github.com/kkharji/sqlite.lua
		-- SQLite LuaJIT binding with a very simple api.
		"kkharji/sqlite.lua",
	},
	keys = { { "<leader>y", "<Cmd>Telescope neoclip<CR>", desc = "Search clipboard history" } },
	opts = {
		history = 1000,
		enable_persistent_history = true,
		keys = {
			telescope = {
				i = {
					select = "<C-y>",
					paste = "<CR>",
					paste_behind = "<C-g>",
					replay = "<C-q>",
					delete = "<C-d>",
					edit = "<C-k>",
				},
			},
		},
	},
}
