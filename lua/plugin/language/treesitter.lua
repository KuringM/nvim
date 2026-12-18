-- https://github.com/nvim-treesitter/nvim-treesitter
-- Nvim Treesitter configurations and abstraction layer

local defaults = {
	"bash",
	"cpp",
	"css",
	"html",
	"javascript",
	"json",
	"python",
	"toml",
	"typescript",
	"yaml",
}

local function language(buf)
	return vim.treesitter.language.get_lang(vim.bo[buf].filetype)
end

local function highlight(buf, lang)
	local ok = pcall(vim.treesitter.start, buf, lang)
	if lang == "bash" or lang == "json" then
		-- A parser can start without highlight queries and clear Vim syntax.
		local valid, query = pcall(vim.treesitter.query.get, lang, "highlights")
		if not ok or not valid or not query then
			vim.bo[buf].syntax = lang == "bash" and "sh" or vim.bo[buf].filetype
		end
	end

	-- VimTeX and UltiSnips also inspect legacy syntax groups in math zones.
	if ok and (lang == "markdown" or lang == "latex") then
		vim.bo[buf].syntax = vim.bo[buf].filetype
	end
	return ok
end

local function setup_treesitter()
	-- Share parser aliases with :InspectTree and plugins without changing filetypes.
	vim.treesitter.language.register("bash", "sh")
	vim.treesitter.language.register("json", "jsonc")

	local ts = require("nvim-treesitter")
	local pending = {}
	local available = require("nvim-treesitter.parsers")
	local can_install = vim.fn.executable("tree-sitter") == 1
	if not can_install then
		vim.notify("Install tree-sitter-cli to enable parser downloads", vim.log.levels.WARN)
	end

	local function install(languages)
		local batch = {}
		for _, lang in ipairs(languages) do
			if can_install and available[lang] and not pending[lang] then
				pending[lang] = true
				batch[lang] = true
			end
		end
		if not next(batch) then
			return
		end

		ts.install(vim.tbl_keys(batch)):await(vim.schedule_wrap(function(err)
			for lang in pairs(batch) do
				pending[lang] = nil
			end
			if err then
				vim.notify(tostring(err), vim.log.levels.WARN)
				return
			end
			-- A buffer may have closed or changed language during compilation.
			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_loaded(buf) and batch[language(buf)] then
					highlight(buf, language(buf))
				end
			end
		end))
	end

	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("ConfigTreesitter", { clear = true }),
		desc = "Use existing parsers first and install missing languages on demand",
		callback = function(event)
			local lang = language(event.buf)
			if lang and not highlight(event.buf, lang) then
				install({ lang })
			end
		end,
	})

	install(defaults)
end

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = setup_treesitter,
}
