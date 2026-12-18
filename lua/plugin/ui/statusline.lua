-- https://github.com/nvim-lualine/lualine.nvim
-- A blazing fast and easy to configure neovim statusline plugin written in pure lua.

local function position()
	return "%l/%L:%c"
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		-- https://github.com/nvim-tree/nvim-web-devicons
		-- Provides Nerd Font icons (glyphs) for use by neovim plugins
		"nvim-tree/nvim-web-devicons",
	},
	opts = function()
		return {
			options = { globalstatus = true },
			sections = {
				lualine_a = { "mode", require("script.ime").status() },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = {}, -- File metadata is grouped in section Y.
				lualine_y = { "filesize", "encoding", "fileformat", "filetype" },
				lualine_z = { position, "progress", "selectioncount" },
			},
		}
	end,
}
