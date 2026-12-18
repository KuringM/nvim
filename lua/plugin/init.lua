-- Keep the load order explicit. Files outside this list stay inactive.
local plugin_modules = {
	-- Editing
	"editing.autopairs",
	"editing.comment",
	"editing.flash",
	"editing.multicursors",
	"editing.surround",

	-- Language
	"language.coc",
	"language.lsp",
	"language.ultisnips",
	"language.markdown",
	"language.tex",
	"language.treesitter",
	"language.conform",

	-- Navigation
	"navigation.anyjump",
	"navigation.fzf",
	"navigation.telescope",
	"navigation.git",

	-- UI
	"ui.bufferline",
	"ui.colorscheme",
	"ui.colorizer",
	"ui.dashboard",
	"ui.fold",
	"ui.hlchunk",
	"ui.hlslens",
	"ui.notify",
	"ui.scrollbar",
	"ui.statuscolumn",
	"ui.statusline",
	"ui.undotree",
	"ui.whichkey",
	"ui.wildmenu",

	-- Utilities
	"utilities.neoclip",
	"utilities.tabular",
	"utilities.misc",
}

local specs = {}
local log = vim.fs.joinpath(vim.fn.stdpath("cache"), "lazy_load_errors.log")

for _, name in ipairs(plugin_modules) do
	local module = "plugin." .. name
	local ok, spec = pcall(require, module)
	if ok and type(spec) == "table" then
		specs[#specs + 1] = spec
	else
		local reason = ok and "Expected a plugin spec table" or tostring(spec)
		local message = module .. ": " .. reason
		-- A read-only cache must not prevent the remaining plugins from loading.
		pcall(vim.fn.writefile, vim.split(message, "\n"), log, "a")
		vim.notify(message, vim.log.levels.ERROR)
	end
end

return specs
