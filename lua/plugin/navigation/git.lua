local function attach_gitsigns(bufnr)
	local gs = require("gitsigns")

	-- Keep Git actions local to buffers tracked by Gitsigns.
	local function map(key, action, desc)
		vim.keymap.set("n", key, action, { buffer = bufnr, silent = true, desc = desc })
	end

	map("<leader>g-", function()
		gs.nav_hunk("prev")
	end, "Previous Git hunk")
	map("<leader>g=", function()
		gs.nav_hunk("next")
	end, "Next Git hunk")

	map("<leader>gb", gs.blame_line, "Show Git blame for the current line")
	map("<leader>gr", gs.reset_hunk, "Reset the current Git hunk")
	map("H", gs.preview_hunk_inline, "Preview the current Git hunk inline")
end

return {
	-- https://github.com/lewis6991/gitsigns.nvim
	-- Git integration for buffers
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "░" },
				delete = { text = "_" },
				changedelete = { text = "▒" },
			},
			on_attach = attach_gitsigns,
		},
	},

	-- https://github.com/kdheepak/lazygit.nvim
	-- Plugin for calling lazygit from within neovim.
	{
		"kdheepak/lazygit.nvim",
		dependencies = {
			-- https://github.com/nvim-lua/plenary.nvim
			-- plenary: full; complete; entire; absolute; unqualified. All the lua functions I don't want to write twice.
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<C-g>", "<Cmd>LazyGit<CR>", desc = "Open LazyGit" },
		},
		init = function()
			-- LazyGit reads its window settings when the plugin loads.
			vim.g.lazygit_floating_window_scaling_factor = 1.0
		end,
	},
}
