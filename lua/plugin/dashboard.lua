-- https://github.com/goolord/alpha-nvim
-- a lua powered greeter like vim-startify / dashboard-nvim

local header = {
	"                                                      ",
	"    ▄▄▄██▀▀▀▒█████ ▓██   ██▓ ▄▄▄▄    ▒█████ ▓██   ██▓ ",
	"      ▒██  ▒██▒  ██▒▒██  ██▒▓█████▄ ▒██▒  ██▒▒██  ██▒ ",
	"      ░██  ▒██░  ██▒ ▒██ ██░▒██▒ ▄██▒██░  ██▒ ▒██ ██░ ",
	"   ▓██▄██▓ ▒██   ██░ ░ ▐██▓░▒██░█▀  ▒██   ██░ ░ ▐██▓░ ",
	"    ▓███▒  ░ ████▓▒░ ░ ██▒▓░░▓█  ▀█▓░ ████▓▒░ ░ ██▒▓░ ",
	"    ▒▓▒▒░  ░ ▒░▒░▒░   ██▒▒▒ ░▒▓███▀▒░ ▒░▒░▒░   ██▒▒▒  ",
	"    ▒ ░▒░    ░ ▒ ▒░ ▓██ ░▒░ ▒░▒   ░   ░ ▒ ▒░ ▓██ ░▒░  ",
	"    ░ ░ ░  ░ ░ ░ ▒  ▒ ▒ ░░   ░    ░ ░ ░ ░ ▒  ▒ ▒ ░░   ",
	"    ░   ░      ░ ░  ░ ░      ░          ░ ░  ░ ░      ",
	"                    ░ ░           ░          ░ ░      ",
	"                                                      ",
}

local function buttons(button)
	-- Open init.lua alongside its directory and keep focus on the file.
	local settings = "<Cmd>edit $MYVIMRC<CR><Cmd>cd %:p:h<CR>"
		.. "<Cmd>belowright split .<CR><Cmd>wincmd k<CR><Cmd>pwd<CR>"

	return {
		button("e", "  > New file", "<Cmd>enew<CR><Cmd>startinsert<CR>"),
		button("f", "  > Find file", "<Cmd>Telescope find_files<CR>"),
		button("r", "  > Recent", "<Cmd>Telescope oldfiles<CR>"),
		button("s", "  > Settings", settings),
		button("q", "  > Quit NVIM", "<Cmd>qa<CR>"),
	}
end

-- Read the plugin count on each redraw, after lazy.nvim has loaded more plugins.
local function footer()
	local stats = require("lazy").stats()
	return {
		"If You Don't Take Risks, You Can't Create a Future.",
		" ",
		"                                  - Monkey D. Luffy",
		" ",
		("             Plugins loaded: %d / %d"):format(stats.loaded, stats.count),
	}
end

return {
	"goolord/alpha-nvim",
	lazy = false,
	opts = function()
		local dashboard = require("alpha.themes.dashboard")
		dashboard.section.header.val = header
		dashboard.section.buttons.val = buttons(dashboard.button)
		dashboard.section.footer.val = footer
		return dashboard.config
	end,
}
