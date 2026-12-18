-- https://github.com/kevinhwang91/nvim-hlslens
-- Hlsearch Lens for Neovim

local function setup_hlslens()
	-- nvim-scrollbar tracks search matches through its own search provider.
	require("hlslens").setup()

	-- Non-recursive mappings keep counts and bypass the Colemak n/N motions.
	local searches = {
		{ "=", "n", "Repeat the last search" },
		{ "-", "N", "Search in the opposite direction" },
		{ "*", "*", "Search forward for the whole word" },
		{ "#", "#", "Search backward for the whole word" },
		{ "g*", "g*", "Search forward for a partial word" },
		{ "g#", "g#", "Search backward for a partial word" },
	}

	local show_lens = [[<Cmd>lua require("hlslens").start()<CR>]]
	for _, search in ipairs(searches) do
		local key, motion, desc = unpack(search)
		vim.keymap.set("n", key, motion .. show_lens, { silent = true, desc = desc })
	end
end

return {
	"kevinhwang91/nvim-hlslens",
	config = setup_hlslens,
}
