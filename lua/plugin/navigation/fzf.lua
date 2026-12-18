-- https://github.com/ibhagwan/fzf-lua
-- Improved fzf.vim written in lua

local function search_project()
	-- Skip the initial grep prompt and filter all matching lines directly in fzf.
	require("fzf-lua").grep({ search = "", fzf_opts = { ["--layout"] = "default" } })
end

local function search_selection()
	require("fzf-lua").grep_visual({ fzf_opts = { ["--layout"] = "default" } })
end

return {
	"ibhagwan/fzf-lua",
	dependencies = {
		-- https://github.com/nvim-tree/nvim-web-devicons
		-- Provides Nerd Font icons (glyphs) for use by neovim plugins
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<C-f>", search_project, mode = "n", desc = "Search project contents" },
		{ "<C-f>", search_selection, mode = "x", desc = "Search project for selected text" },
	},
	opts = {
		winopts = { preview = { layout = "vertical" } },
		keymap = {
			-- Neovim window and preview controls
			builtin = {
				["<C-f>"] = "toggle-fullscreen",
				["<C-r>"] = "toggle-preview-wrap",
				["<C-p>"] = "toggle-preview",
				["<C-y>"] = "preview-page-down",
				["<C-l>"] = "preview-page-up",
				["<S-Left>"] = "preview-reset",
			},
			-- Native fzf actions for the query and results list
			fzf = {
				["esc"] = "abort",
				["ctrl-h"] = "unix-line-discard",
				["ctrl-k"] = "half-page-down",
				["ctrl-b"] = "half-page-up",
				["ctrl-n"] = "beginning-of-line",
				["ctrl-a"] = "end-of-line",
				["alt-a"] = "toggle-all",
				["ctrl-e"] = "down",
				["ctrl-u"] = "up",
			},
		},
	},
}
