-- https://github.com/lervag/vimtex
-- VimTeX: A modern Vim and neovim filetype plugin for LaTeX files.

return {
	"lervag/vimtex",
	lazy = false,
	init = function()
		vim.g.tex_flavor = "latex"
		vim.g.vimtex_quickfix_mode = 0
		if vim.fn.has("mac") == 1 then
			vim.g.vimtex_view_method = "skim"
		end
	end,
}
