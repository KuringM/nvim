-- Report failures without interrupting the rest of startup.
local function load_module(name)
	local ok, err = pcall(require, name)
	if not ok then
		vim.notify("加载模块失败: " .. name .. "\n错误: " .. tostring(err), vim.log.levels.ERROR)
	end
end

-- Set the leader keys in config.keymaps before plugins register mappings.
load_module("config.options")
load_module("config.keymaps")
load_module("config.autocmd")

-- Register normalization before Conform installs its save hook.
load_module("script.markdown")
load_module("config.lazy")

-- Custom scripts
load_module("script.compile_run")
load_module("script.sortABC")
load_module("script.im-select")
