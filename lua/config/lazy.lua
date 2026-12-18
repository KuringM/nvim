local fn = vim.fn
local uv = vim.uv or vim.loop

local function bootstrap()
	local path = vim.fs.joinpath(fn.stdpath("data"), "lazy", "lazy.nvim")
	if not uv.fs_stat(path) then
		local output = fn.system({
			"git",
			"clone",
			"--filter=blob:none",
			"--branch=stable",
			"https://github.com/folke/lazy.nvim.git",
			path,
		})
		if vim.v.shell_error ~= 0 then
			-- Let init.lua report the error and continue loading local scripts.
			error("Failed to clone lazy.nvim:\n" .. output)
		end
	end
	vim.opt.rtp:prepend(path)
end

local function configure_view()
	-- Lazy's internal view API may change independently of setup().
	local ok, view = pcall(require, "lazy.view.config")
	if not ok or type(view) ~= "table" or type(view.commands) ~= "table" then
		return
	end

	-- Space is the leader. Keep global actions on Lazy's default keys.
	local keys = {
		install = "i",
		update = "u",
		sync = "s",
		clean = "cl",
		check = "ch",
		log = "l",
		restore = "rs",
	}
	for name, key in pairs(keys) do
		local command = view.commands[name]
		if command then
			command.key_plugin = "<leader>" .. key
		end
	end

	if view.commands.profile then
		view.commands.profile.key = "<leader>p"
	end
end

bootstrap()
configure_view()

require("lazy").setup({
	spec = require("plugin"),
	install = { colorscheme = { "deus" } },
	checker = { enabled = true, notify = false },
})

vim.keymap.set("n", "<leader>pl", "<Cmd>Lazy<CR>", { silent = true, desc = "Open Lazy" })
