-- https://github.com/gelguy/wilder.nvim
-- A more adventurous wildmenu

local function setup_wilder()
	local wilder = require("wilder")
	wilder.setup({
		modes = { ":", "/", "?" },
		next_key = "<C-I>",
		previous_key = "<C-N>",
	})

	wilder.set_option("pipeline", {
		wilder.branch(
			wilder.python_file_finder_pipeline({
				file_command = { "rg", "--files" },
				dir_command = { "fd", "--type", "d" },
				filters = { "fuzzy_filter", "difflib_sorter" },
			}),
			wilder.cmdline_pipeline({
				language = "vim",
				fuzzy = 1,
			}),
			wilder.python_search_pipeline({
				pattern = wilder.python_fuzzy_pattern(),
				sorter = wilder.python_difflib_sorter(),
				engine = "re",
			})
		),
	})

	wilder.set_option(
		"renderer",
		wilder.popupmenu_renderer(wilder.popupmenu_palette_theme({
			highlighter = {
				wilder.basic_highlighter(),
				wilder.lua_fzy_highlighter(),
			},
			highlights = {
				accent = wilder.make_hl("WilderAccent", "Pmenu", { { a = 1 }, { a = 1 }, { foreground = "#f4468f" } }),
				border = "Normal",
			},
			left = { " ", wilder.popupmenu_devicons() },
			right = { " ", wilder.popupmenu_scrollbar() },
			border = "rounded",
			max_height = "25%",
			min_height = 0,
			prompt_position = "top",
			reverse = 0,
		}))
	)
end

return {
	"gelguy/wilder.nvim",
	dependencies = {
		-- https://github.com/nvim-tree/nvim-web-devicons
		-- Provides Nerd Font icons (glyphs) for use by neovim plugins
		"nvim-tree/nvim-web-devicons",

		-- https://github.com/romgrk/fzy-lua-native
		-- Luajit FFI bindings to FZY
		"romgrk/fzy-lua-native",
	},
	build = ":UpdateRemotePlugins",
	config = setup_wilder,
}
