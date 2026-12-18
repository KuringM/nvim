local opt = vim.opt
local fn = vim.fn

-- 文件与目录
opt.clipboard:append("unnamedplus")
opt.fileencodings = { "utf-8", "ucs-bom", "gb18030" }
opt.autochdir = true
opt.secure = true

-- 窗口与显示
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 4
opt.splitright = true
opt.splitbelow = true
opt.list = true
opt.listchars = { tab = "| ", trail = "▫" }
opt.visualbell = true
opt.virtualedit = "block"

-- 使用实际的 Tab 字符，显示宽度和缩进步长均为两列。
opt.expandtab = false
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.formatoptions:remove({ "t", "c" }) -- 禁止正文和注释按 textwidth 自动折行

-- 折叠与视图
opt.foldmethod = "indent"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.viewoptions = { "cursor", "folds", "slash", "unix" }

-- 搜索、替换与补全
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.completeopt = { "menuone", "noinsert", "noselect", "preview" }
opt.shortmess:append("c") -- 隐藏插入模式的补全消息

-- 时间单位为毫秒
opt.timeoutlen = 500 -- 等待组合键的后续按键
opt.ttimeoutlen = 0 -- 不额外等待终端按键序列
opt.updatetime = 100 -- 影响 CursorHold 和交换文件写入

-- 保留原有缓存路径，确保已有的撤销历史仍可读取。
local cache = vim.fs.joinpath(fn.stdpath("cache"), "tmp")
local backup = vim.fs.joinpath(cache, "backup")
local undo = vim.fs.joinpath(cache, "undo")

fn.mkdir(backup, "p")
fn.mkdir(undo, "p")
opt.backupdir = { backup, "." }
opt.directory = { backup, "." }
opt.undodir = { undo, "." }
opt.undofile = true

-- 恢复上次编辑的行
local group = vim.api.nvim_create_augroup("ConfigOptions", { clear = true })
vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	desc = "恢复上次编辑的行",
	callback = function()
		local row = fn.line([['"]])
		if row > 1 and row <= fn.line("$") then
			vim.cmd([[normal! g'"]])
		end
	end,
})

-- 内置终端
vim.api.nvim_create_autocmd("TermOpen", {
	group = group,
	pattern = "term://*",
	command = "startinsert",
})

vim.keymap.set("t", "<C-N>", [[<C-\><C-N>]], { silent = true, desc = "退出终端输入模式" })
vim.keymap.set("t", "<C-O>", [[<C-\><C-N><C-O>]], { silent = true, desc = "跳回上一位置" })

-- 首次启动时从模板创建本机配置，后续启动保留本地修改。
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
