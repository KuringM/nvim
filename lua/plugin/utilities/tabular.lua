-- https://github.com/godlygeek/tabular
-- Vim script for text filtering and alignment

local function align(key, pattern, label)
	return {
		"<leader>a" .. key,
		":Tabularize /" .. pattern .. "/l1l1l1<CR>",
		mode = { "n", "x" },
		desc = "Align on " .. label,
	}
end

local function setup_tabular()
	vim.cmd([[
		AddTabularPattern! first_comma /^[^,]*\zs,/l1l1l1
		AddTabularPattern! first_< /^[^<]*\zs</l1l1l1
		AddTabularPattern! first_= /^[^=]*\zs=/l1l1l1
		AddTabularPattern! first_-- /^.\{-}\zs--/l1l1l1
		AddTabularPipeline! multiple_spaces / \{2,}/
		\ map(a:lines, "substitute(v:val, ' \{2,}', '  ', 'g')")
		\   | tabular#TabularizeStrings(a:lines, '  ', 'l0')
	]])
end

return {
	"godlygeek/tabular",
	cmd = "Tabularize",
	keys = {
		{ [[\t]], ":Tabularize //l1l1l1" .. string.rep("<Left>", 7), mode = { "n", "x" }, desc = "Align on pattern" },
		align("=", "=", "equals"),
		align(":", [[:\zs]], "colon"),
		align(",", [[,\zs]], "comma"),
		align("--", "--", "double dash"),
		align("//", [[\/\/]], "double slash"),
	},
	config = setup_tabular,
}
