-- https://github.com/nvim-telescope/telescope.nvim
-- Find, Filter, Preview, Pick. All lua, all the time.

local function map_pickers()
	local builtin = require("telescope.builtin")
	local pickers = {
		{ "<leader>tf", builtin.find_files, "Find files" },
		{ "<leader>tb", builtin.buffers, "List buffers" },
		{ "<leader>to", builtin.oldfiles, "Open recent files" },
		{ "<leader>ts", builtin.spell_suggest, "Suggest spelling corrections" },
		{ "<leader>td", builtin.diagnostics, "List diagnostics" },
		{ "<leader>tg", builtin.git_status, "Show Git status" },
		{ "<leader>tt", builtin.treesitter, "List Tree-sitter symbols" },
		{ ":", builtin.commands, "List commands" },
	}

	for _, picker in ipairs(pickers) do
		local key, action, desc = unpack(picker)
		vim.keymap.set("n", key, action, { nowait = true, desc = desc })
	end
end

local function setup_telescope(_, opts)
	local telescope = require("telescope")
	telescope.setup(opts)
	map_pickers()

	-- Keep built-in pickers available if an optional extension fails to load.
	for _, name in ipairs({ "fzf", "simulators" }) do
		local ok, err = pcall(telescope.load_extension, name)
		if not ok then
			vim.notify(("Telescope [%s]: %s"):format(name, err), vim.log.levels.WARN)
		end
	end
end

return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		-- https://github.com/nvim-lua/plenary.nvim
		-- plenary: full; complete; entire; absolute; unqualified. All the lua functions I don't want to write twice.
		"nvim-lua/plenary.nvim",

		-- https://github.com/nvim-telescope/telescope-fzf-native.nvim
		-- FZF sorter for telescope written in c
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },

		-- https://github.com/stevearc/dressing.nvim
		-- Neovim plugin to improve the default vim.ui interfaces
		{
			"stevearc/dressing.nvim",
			opts = {
				select = {
					get_config = function(opts)
						if opts.kind == "codeaction" then
							return {
								backend = "telescope",
								telescope = require("telescope.themes").get_cursor(),
							}
						end
					end,
				},
			},
		},

		-- https://github.com/dimaportenko/telescope-simulators.nvim
		-- A telescope.nvim extension to open iOS simulators and Android emulators.
		"dimaportenko/telescope-simulators.nvim",

		-- https://github.com/folke/trouble.nvim
		-- 🚦 A pretty diagnostics, references, telescope results, quickfix and location list to help you solve all the trouble your code is causing.
		{
			"folke/trouble.nvim",
			opts = {
				keys = { ["<esc>"] = "close", u = "prev", e = "next" },
			},
		},
	},
	opts = {
		defaults = {
			mappings = {
				i = {
					["<C-h>"] = "which_key",
					["<C-u>"] = "move_selection_previous",
					["<C-e>"] = "move_selection_next",
					["<C-l>"] = "preview_scrolling_up",
					["<C-y>"] = "preview_scrolling_down",
					["<C-n>"] = "cycle_history_next",
					["<C-p>"] = "cycle_history_prev",
					["<esc>"] = "close",
				},
			},
			layout_strategy = "vertical",
			layout_config = { width = 0.9, height = 0.9 },
			prompt_prefix = "🔍 ",
			selection_caret = " ",
			path_display = { "truncate" },

			-- Match literal text and ignore case unless the query contains uppercase letters.
			vimgrep_arguments = {
				"rg",
				"--color=never",
				"--no-heading",
				"--with-filename",
				"--line-number",
				"--column",
				"--fixed-strings",
				"--smart-case",
				"--trim",
			},
		},
		extensions = {
			simulators = { android_emulator = false, apple_simulator = true },
		},
	},
	config = setup_telescope,
}
