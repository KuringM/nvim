local function apply_deus_highlights()
	local colors = require("colors")
	local highlight = vim.api.nvim_set_hl

	highlight(0, "NormalFloat", { link = "Normal" })
	highlight(0, "FloatBorder", { link = "Comment" })
	highlight(0, "NonText", { fg = colors.non_text, ctermfg = "Gray" })
end

local function setup_deus()
	vim.opt.termguicolors = true

	-- Register before loading Deus so initial setup and reloads share the same overrides.
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("DeusHighlights", { clear = true }),
		pattern = "deus",
		desc = "Restore custom float and non-text highlights for Deus",
		callback = apply_deus_highlights,
	})

	vim.cmd.colorscheme("deus")
end

return {
	-- https://github.com/theniceboy/nvim-deus
	-- Use Deus as the default Neovim color scheme.
	{
		"theniceboy/nvim-deus",
		lazy = false,
		priority = 1000,
		config = setup_deus,
	},

	-- https://github.com/nvim-zh/colorful-winsep.nvim
	-- Highlight the active window with colored separators.
	{
		"nvim-zh/colorful-winsep.nvim",
		event = "WinNew",
		config = true,
	},
}
