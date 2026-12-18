-- 单个模块加载失败时报告错误，继续加载其余配置。
local function load_module(name)
	local ok, err = pcall(require, name)
	if not ok then
		vim.notify("加载模块失败: " .. name .. "\n错误: " .. tostring(err), vim.log.levels.ERROR)
	end
end

-- 基础配置。keymaps 中的 Leader 键需要在插件注册快捷键前设置。
load_module("config.options")
load_module("config.keymaps")
load_module("config.autocmd")

load_module("lazynvim")

-- 自定义脚本
load_module("script.compile_run")
load_module("script.sortABC")
load_module("script.TurnCP2EP")
load_module("script.im-select")
