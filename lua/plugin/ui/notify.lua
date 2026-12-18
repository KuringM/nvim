-- https://github.com/rcarriga/nvim-notify
-- A fancy, configurable, notification manager for NeoVim

local function show_history()
	-- Resolve the optional Telescope extension only when opening the history.
	local ok, picker = pcall(function()
		return require("telescope").extensions.notify.notify
	end)
	if not ok or type(picker) ~= "function" then
		vim.cmd("Notifications")
		return
	end

	picker({
		layout_strategy = "vertical",
		layout_config = { width = 0.9, height = 0.9 },
		wrap_results = true,
	})
end

local function setup_notify(_, opts)
	local notify = require("notify")
	notify.setup(opts)
	vim.notify = notify

	vim.keymap.set("n", "<leader>;", show_history, { silent = true, desc = "Show notification history" })
end

return {
	"rcarriga/nvim-notify",
	opts = {
		timeout = 1000, -- Milliseconds
		max_height = 5,
		stages = "slide",
		fps = 60,
		render = "wrapped-compact",
		on_open = function(win)
			vim.api.nvim_win_set_config(win, { border = "none" })
		end,
	},
	config = setup_notify,
}
