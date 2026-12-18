-- Keep the load order explicit. Files outside this list stay inactive.
local plugin_modules = {
	-- Editing
	"autopairs",
	"comment",
	"flash",
	"multicursors",
	"surround",

	-- Language
	"coc",
	"lsp",
	"ultisnips",
	"markdown",
	"tex",
	"treesitter",
	"conform",

	-- Navigation
	"anyjump",
	"fzf",
	"telescope",

	-- Git
	"git",

	-- UI
	"bufferline",
	"colorscheme",
	"colorizer",
	"dashboard",
	"fold",
	"hlchunk",
	"hlslens",
	"notify",
	"scrollbar",
	"statuscolumn",
	"statusline",
	"undotree",
	"whichkey",
	"wildmenu",

	-- Utilities
	"neoclip",
	"tabular",
	"utilities",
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
