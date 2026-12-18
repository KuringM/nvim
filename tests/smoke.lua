-- Run from the repository root with Lua 5.3+, LuaJIT or texlua.
-- Only stub the editor APIs reached by these checks. No plugins are downloaded.
package.path = "./lua/?.lua;./lua/?/init.lua;" .. package.path
local keys, events = {}, {}
local function identity(value)
	return value
end

vim = {
	api = {
		nvim_create_augroup = identity,
		nvim_create_autocmd = function(event, opts)
			events[event] = opts.callback
		end,
	},
	bo = { [1] = { filetype = "markdown", modifiable = true } },
	fn = {
		stdpath = function() return "/tmp" end,
		has = function() return 0 end,
		executable = function() return 1 end,
		mode = function() return "n" end,
	},
	fs = { joinpath = function(...) return table.concat({ ... }, "/") end },
	g = {},
	keymap = { set = function(_, key, action) keys[key] = action end },
	list_slice = function(list)
		local copy = {}
		for i, v in ipairs(list) do copy[i] = v end
		return copy
	end,
	log = { levels = { WARN = 2 } },
	notify = function(message) error(message) end,
	schedule_wrap = identity,
	split = function(line) return { line } end,
	tbl_keys = function(tbl)
		local list = {}
		for k in pairs(tbl) do list[#list + 1] = k end
		return list
	end,
}

local specs = require("plugin")
local seen = {}
local function check(spec)
	if type(spec[1]) == "table" then
		for _, nested in ipairs(spec) do check(nested) end
		return
	end
	assert(type(spec[1]) == "string" and spec[1]:match("^.+/.+$"))
	assert(not seen[spec[1]], "Duplicate spec: " .. spec[1])
	seen[spec[1]] = spec
end
for _, spec in ipairs(specs) do check(spec) end
assert(seen["SirVer/ultisnips"] and not seen["L3MON4D3/LuaSnip"])
assert(not seen["romus204/tree-sitter-manager.nvim"])
assert(seen["stevearc/conform.nvim"].opts.format_on_save(1).timeout_ms == 500)
assert(require("script.ime").status() == nil and not keys.nei)

local line = "[cba](CBA){baa} [3x] [中] ([zy])"
vim.api.nvim_get_current_line = function() return line end
vim.api.nvim_set_current_line = function(value) line = value end
require("script.sort_brackets")
keys["<leader>sb"]()
assert(line == "[abc](ABC){aab} [3x] [中] ([yz])")

require("script.markdown")
line = "你好，世界——测试。"
vim.api.nvim_buf_get_lines = function() return { line } end
vim.api.nvim_buf_set_lines = function(_, _, _, _, lines) line = lines[1] end
local code = 1
vim.system = function(_, opts)
	return { wait = function() return { code = code, stdout = opts.stdin } end }
end
local warned = false
local notify = vim.notify
vim.notify = function() warned = true end
events.BufWritePre({ buf = 1 })
assert(warned and line == "你好，世界——测试。")
vim.notify = notify
code = 0
events.BufWritePre({ buf = 1 })
assert(line == "你好, 世界 -- 测试. ")

-- Opening a file twice while its parser is compiling must queue only one job.
local requests, callbacks = {}, {}
package.loaded["nvim-treesitter.parsers"] = setmetatable({}, { __index = function() return {} end })
package.loaded["nvim-treesitter"] = {
	install = function(batch)
		requests[#requests + 1] = batch
		return { await = function(_, done) callbacks[#callbacks + 1] = done end }
	end,
}
local installed = { markdown = true }
local started
local aliases = {}
local queries = { bash = true, json = true }
vim.treesitter = {
	language = {
		register = function(lang, ft) aliases[ft] = lang end,
		get_lang = function(ft) return aliases[ft] or ft end,
	},
	query = { get = function(lang, kind)
		assert(kind == "highlights")
		return queries[lang]
	end },
	start = function(_, lang)
		assert(installed[lang])
		started = lang
		vim.bo[1].syntax = ""
	end,
}
vim.api.nvim_list_bufs = function() return { 1 } end
vim.api.nvim_buf_is_loaded = function() return true end
seen["nvim-treesitter/nvim-treesitter"].config()
events.FileType({ buf = 1 })
assert(#requests == 1 and #requests[1] == 10 and vim.bo[1].syntax == "markdown")
assert(vim.treesitter.language.get_lang("jsonc") == "json")
vim.bo[1].filetype = "jsonc"
events.FileType({ buf = 1 })
assert(vim.bo[1].syntax == "jsonc")
installed.json = true
callbacks[1]()
assert(#requests == 1 and started == "json" and vim.bo[1].syntax == "")
for _, ft in ipairs({ "json", "jsonc" }) do
	vim.bo[1].filetype = ft
	queries.json = nil
	events.FileType({ buf = 1 })
	assert(vim.bo[1].syntax == ft and vim.bo[1].filetype == ft and #requests == 1)
	queries.json = true
	events.FileType({ buf = 1 })
	assert(started == "json" and vim.bo[1].syntax == "")
end
-- Keep the sh filetype for LSP while selecting the Bash parser for highlighting.
vim.bo[1].filetype = "sh"
events.FileType({ buf = 1 })
assert(vim.bo[1].syntax == "sh" and requests[2][1] == "bash")
installed.bash = true
callbacks[2]()
assert(started == "bash" and vim.bo[1].filetype == "sh" and vim.bo[1].syntax == "")
queries.bash = nil
events.FileType({ buf = 1 })
assert(vim.bo[1].syntax == "sh" and #requests == 2)
vim.bo[1].filetype = "rust"
events.FileType({ buf = 1 })
events.FileType({ buf = 1 })
assert(#requests == 3 and requests[3][1] == "rust")
print(("OK: %d modules, %d plugin specs"):format(#specs, #vim.tbl_keys(seen)))
