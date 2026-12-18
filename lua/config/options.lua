local opt = vim.opt
local fn = vim.fn

-- General
opt.clipboard:append("unnamedplus")
opt.fileencodings = { "utf-8", "ucs-bom", "gb18030" }
opt.autochdir = true -- Follow the current file's directory
opt.secure = true

-- Windows and display
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 4 -- Aim for four lines of context above and below the cursor
opt.splitright = true
opt.splitbelow = true
opt.list = true
opt.listchars = { tab = "| ", trail = "▫" }
opt.visualbell = true
opt.virtualedit = "block" -- Allow block selections past the end of a line

-- Indentation
opt.expandtab = false -- Use literal tabs for indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.formatoptions:remove({ "t", "c" }) -- Keep text and comments from wrapping automatically at textwidth

-- Folds and views
opt.foldmethod = "indent"
opt.foldlevel = 99
opt.foldlevelstart = 99 -- Open files with folds expanded
opt.viewoptions = { "cursor", "folds", "slash", "unix" }

-- Search and substitution
opt.ignorecase = true
opt.smartcase = true -- Match case when the search pattern contains uppercase letters
opt.inccommand = "split" -- Preview off-screen substitutions in a split

-- Completion
opt.completeopt = {
	"menuone", -- Show the menu even for a single match
	"noinsert", -- Wait for a selection before inserting a match
	"noselect", -- Start with no match selected
	"preview", -- Show extra information in the preview window when available
}
opt.shortmess:append("c") -- Suppress completion messages in Insert mode

-- Timing (milliseconds)
opt.timeoutlen = 500 -- Wait for the next key in a mapping
opt.ttimeoutlen = 0 -- Process terminal key codes without an extra delay
opt.updatetime = 100 -- Idle time before CursorHold and swap file updates

-- Keep the existing cache paths so previous undo history remains available.
local cache = vim.fs.joinpath(fn.stdpath("cache"), "tmp")
local backup = vim.fs.joinpath(cache, "backup")
local undo = vim.fs.joinpath(cache, "undo")

fn.mkdir(backup, "p")
fn.mkdir(undo, "p")
opt.backupdir = { backup, "." }
opt.directory = { backup, "." }
opt.undodir = { undo, "." }
opt.undofile = true

-- Cursor position
local group = vim.api.nvim_create_augroup("ConfigOptions", { clear = true })
vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	desc = "Restore the last edited line",
	callback = function()
		local row = fn.line([['"]])
		if row > 1 and row <= fn.line("$") then
			vim.cmd([[normal! g'"]])
		end
	end,
})

-- Built-in terminal
vim.api.nvim_create_autocmd("TermOpen", {
	group = group,
	pattern = "term://*",
	command = "startinsert",
})

vim.keymap.set("t", "<C-N>", [[<C-\><C-N>]], { silent = true, desc = "Leave terminal input mode" })
vim.keymap.set("t", "<C-O>", [[<C-\><C-N><C-O>]], { silent = true, desc = "Leave terminal input mode and jump back" })

-- Create the machine-specific config from the template only if it is missing.
local uv = vim.uv or vim.loop
local lua_dir = vim.fs.joinpath(fn.stdpath("config"), "lua")
local machine_config = vim.fs.joinpath(lua_dir, "machine_specific.lua")
if not uv.fs_stat(machine_config) then
	local template = vim.fs.joinpath(lua_dir, "config", "_machine_specific_default.lua")
	local ok, err = uv.fs_copyfile(template, machine_config, { excl = true })
	if not ok then
		error("创建本机配置失败: " .. tostring(err))
	end
end

require("machine_specific")
