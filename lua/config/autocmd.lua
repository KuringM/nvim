local api = vim.api
local fn = vim.fn
local autocmd = api.nvim_create_autocmd
local group = api.nvim_create_augroup("ConfigAutocmds", { clear = true })

-- Files and windows
autocmd("BufEnter", {
	group = group,
	desc = "Keep a separate working directory for each file window",
	callback = function(event)
		if vim.bo[event.buf].buftype ~= "" then
			return
		end

		local path = api.nvim_buf_get_name(event.buf)
		if path == "" or path:match("^%a[%w+.-]*://") then
			return
		end

		local dir = fn.fnamemodify(path, ":h")
		if fn.isdirectory(dir) == 1 then
			vim.cmd("lcd " .. fn.fnameescape(dir))
		end
	end,
})

autocmd("BufReadPost", {
	group = group,
	desc = "Restore the last edited line",
	callback = function(event)
		if event.buf ~= api.nvim_get_current_buf() or vim.bo[event.buf].buftype ~= "" then
			return
		end

		local row = fn.line([['"]])
		if row > 1 and row <= fn.line("$") then
			vim.cmd([[normal! g'"]])
		end
	end,
})

autocmd("TermOpen", {
	group = group,
	pattern = "term://*",
	desc = "Enter input mode when a terminal opens",
	command = "startinsert",
})

-- File types
autocmd({ "BufRead", "BufNewFile" }, {
	group = group,
	pattern = "*.json",
	desc = "Allow comments in JSON files",
	command = "setlocal filetype=jsonc",
})

autocmd("BufReadPost", {
	group = group,
	pattern = "*.md",
	desc = "Refresh Markdown highlighting after reading a file",
	callback = function()
		vim.cmd("runtime! syntax/markdown.vim")
		-- Only older Tree-sitter setups expose this command.
		if fn.exists(":TSBufEnable") == 2 then
			vim.cmd("TSBufEnable highlight")
		end
	end,
})

-- Editing feedback
autocmd("TextYankPost", {
	group = group,
	desc = "Highlight yanked text briefly",
	callback = function()
		local hl = vim.hl or vim.highlight
		local highlight = hl.hl_op or hl.on_yank
		highlight({ higroup = "IncSearch", timeout = 100 })
	end,
})

-- External file changes
autocmd({ "BufEnter", "CursorHold", "FocusGained" }, {
	group = group,
	desc = "Check for changes made outside Neovim",
	command = "checktime",
})

autocmd("FileChangedShellPost", {
	group = group,
	desc = "Report external file changes",
	callback = function(event)
		vim.notify("检测到外部文件变更：" .. event.file)
	end,
})
