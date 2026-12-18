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

		local dir = vim.fs.root(event.buf, { "__vim_project_root", ".git" }) or vim.fs.dirname(path)
		if fn.isdirectory(dir) == 1 then
			vim.cmd.lcd({ args = { dir } })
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

-- Detect JSON with comments before FileType handlers run.
vim.filetype.add({ extension = { json = "jsonc" } })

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
