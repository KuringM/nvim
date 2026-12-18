local interpreters = {
	javascript = "node",
	lua = "luajit",
	python = "python3",
	sh = "bash",
}

local function terminal(args, on_exit)
	vim.cmd("belowright new")
	vim.cmd("resize -5")
	if vim.fn.jobstart(args, { term = true, on_exit = on_exit }) <= 0 then
		vim.notify("Failed to run " .. args[1], vim.log.levels.ERROR)
	end
end

local function run_file()
	vim.cmd.write()
	local ft = vim.bo.filetype
	local path = vim.api.nvim_buf_get_name(0)
	if interpreters[ft] then
		terminal({ interpreters[ft], path })
	elseif ft == "c" then
		-- Keep the executable separate from any same-named file in the project.
		local output = vim.fn.tempname()
		terminal({ "sh", "-c", [[gcc "$1" -o "$2" && "$2"]], "nvim-run", path, output }, function()
			vim.fn.delete(output)
		end)
	elseif ft == "html" then
		vim.ui.open(path)
	elseif ft == "markdown" then
		vim.cmd("MarkdownPreview")
	elseif ft == "tex" then
		vim.cmd("VimtexCompile")
	elseif ft == "dart" then
		local args = {}
		if vim.g.flutter_default_device then
			args = { "-d", vim.g.flutter_default_device }
		end
		vim.list_extend(args, vim.split(vim.g.flutter_run_args or "", "%s+", { trimempty = true }))
		vim.cmd.FlutterRun({ args = args })
	else
		vim.notify("No runner for " .. ft, vim.log.levels.INFO)
	end
end

vim.keymap.set("n", "r", run_file, { silent = true, desc = "Save and run or preview the current file" })
