local mark_map = {
	["。"] = ". ",
	["．"] = ". ",
	["，"] = ", ",
	["；"] = ";",
	["？"] = "?",
	["："] = ": ",
	["‘"] = "'",
	["’"] = "'",
	["“"] = '"',
	["”"] = '"',
	["《"] = "<",
	["》"] = ">",
	["—"] = "-",
	["•"] = "-",
	["）"] = ")",
	["（"] = "(",
	["……"] = "^",
	["¥"] = "$",
	["！"] = "!",
	["·"] = "`",
	["【"] = "[",
	["】"] = "]",
	["｜"] = "|",
}

local function normalize(line)
	-- Match the two-character dash before individual punctuation marks.
	line = line:gsub("——", " -- ")
	for mark, replacement in pairs(mark_map) do
		line = line:gsub(mark, replacement)
	end
	return line
end

local function normalize_markdown(event)
	local buf = event.buf
	if not vim.bo[buf].modifiable then
		return
	end
	local original = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
	local lines = vim.list_slice(original)
	if vim.fn.mode() == "n" then
		for i, line in ipairs(lines) do
			lines[i] = normalize(line)
		end
	end

	-- Never replace a buffer with a failed filter's stderr or partial output.
	if vim.fn.executable("python3") == 1 then
		local code = "import sys, unicodedata; sys.stdout.write(unicodedata.normalize('NFKC', sys.stdin.read()))"
		local result = vim.system({ "python3", "-I", "-X", "utf8", "-c", code }, {
			stdin = table.concat(lines, "\n"),
			text = true,
		}):wait(3000)
		if result.code ~= 0 or not result.stdout then
			vim.notify("Markdown normalization failed", vim.log.levels.WARN)
			return
		end
		lines = vim.split(result.stdout, "\n", { plain = true })
	end

	for i, line in ipairs(lines) do
		if line ~= original[i] then
			vim.api.nvim_buf_set_lines(buf, i - 1, i, false, { line })
		end
	end
end

vim.api.nvim_create_autocmd("BufWritePre", {
	group = vim.api.nvim_create_augroup("MarkdownNormalization", { clear = true }),
	pattern = "*.md",
	desc = "Normalize punctuation and Unicode before formatting Markdown",
	callback = normalize_markdown,
})
