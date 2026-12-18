-- https://github.com/akinsho/bufferline.nvim
-- A snazzy bufferline for Neovim

-- Keep diagnostic counts in severity order as they change.
local diagnostics = {
	{ level = "error", icon = "" },
	{ level = "warning", icon = "" },
	{ level = "info", icon = "" },
	{ level = "hint", icon = "" },
}

local function diagnostics_indicator(_, _, counts)
	local items = {}
	for _, diagnostic in ipairs(diagnostics) do
		local count = counts[diagnostic.level] or 0
		if count > 0 then
			items[#items + 1] = count .. diagnostic.icon
		end
	end
	return #items > 0 and (" " .. table.concat(items, " ") .. " ") or ""
end

return {
	"akinsho/bufferline.nvim",
	dependencies = {
		-- https://github.com/nvim-tree/nvim-web-devicons
		-- Provides Nerd Font icons (glyphs) for use by neovim plugins
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		options = {
			mode = "tabs", -- Match the tab navigation mappings in config.keymaps.
			diagnostics = "nvim_lsp",
			diagnostics_indicator = diagnostics_indicator,

			enforce_regular_tabs = true,
			tab_size = 16,
			separator_style = "thick",
			show_duplicate_prefix = false,
			show_buffer_close_icons = false,
			show_close_icon = false,
		},
		highlights = {
			-- Follow the active colorscheme when it changes.
			fill = { bg = { highlight = "Normal", attribute = "bg" } },
		},
	},
}
