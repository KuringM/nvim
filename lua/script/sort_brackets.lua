local function sort_letters(open, letters, close)
	local chars = {}
	for char in letters:gmatch(".") do
		chars[#chars + 1] = char
	end
	table.sort(chars)
	return open .. table.concat(chars) .. close
end

local function sort_brackets()
	local original = vim.api.nvim_get_current_line()
	local line = original
	for _, pattern in ipairs({ "(%[)([a-zA-Z]+)(%])", "(%()([a-zA-Z]+)(%))", "({)([a-zA-Z]+)(})" }) do
		line = line:gsub(pattern, sort_letters)
	end
	if line ~= original then
		vim.api.nvim_set_current_line(line)
	end
end

vim.keymap.set("n", "<leader>sb", sort_brackets, { desc = "Sort letters in brackets" })
