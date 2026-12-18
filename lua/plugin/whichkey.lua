-- https://github.com/folke/which-key.nvim
-- 💥   Create key bindings that stick. WhichKey helps you remember your Neovim keymaps, by showing available keybindings in a popup as you type.

return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
		keys = {
			scroll_down = "<C-E>",
			scroll_up = "<C-U>",
		},

		-- Label existing prefixes only. Keep actions and descriptions with their mappings.
		spec = {
			{ "<leader>g", group = "Git" },
			{ "<leader>s", group = "Editing and toggles" },
			{ "<leader>t", group = "Telescope and tables" },
			{ "sm", group = "Move window", mode = { "n", "v", "o" } },
			{ "tm", group = "Manage tabs", mode = { "n", "v", "o" } },
		},
	},
}
