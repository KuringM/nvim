return {
	-- https://github.com/yianwillis/vimcdoc
	-- Vim 中文文档计划
	{
		"yianwillis/vimcdoc",
		lazy = false,
	},

	-- https://github.com/dstein64/vim-startuptime
	-- A plugin for viewing Vim and Neovim startup event timing information.
	{
		"dstein64/vim-startuptime",
		cmd = "StartupTime",
	},

	-- https://github.com/sjl/clam.vim
	-- A lightweight Vim plugin for working with shell commands.
	{
		"sjl/clam.vim",
		cmd = "Clam",
	},

	-- https://github.com/AmaiSaeta/capture.vim
	-- Capture ex-command output to new buffer.
	{
		"AmaiSaeta/capture.vim",
		cmd = "Capture",
	},

	-- https://github.com/fladson/vim-kitty
	-- Vim syntax highlighting for Kitty terminal config files
	{
		"fladson/vim-kitty",
		ft = "kitty",
	},

	-- https://github.com/theniceboy/antovim
	-- Super-simple vim plugin for cycling through antonyms/words related to word under cursor
	{
		"theniceboy/antovim",
		keys = { "gs" },
	},

	-- https://github.com/vim-scripts/Tabmerge
	-- Merge a tab's windows with the current tab
	{
		"vim-scripts/Tabmerge",
		cmd = "Tabmerge",
		keys = {
			{ "tme", "<Cmd>Tabmerge<CR><C-w>t<C-w>H<C-w>l", mode = { "n", "x" }, desc = "Merge tabs" },
		},
	},
}
