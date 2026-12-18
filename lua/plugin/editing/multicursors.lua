-- https://github.com/mg979/vim-visual-multi
-- Multiple cursors plugin for vim/neovim

local function setup_multicursors()
	-- A single prefix applies to the default, visual and buffer-local mappings.
	vim.g.VM_leader = ","

	-- Match the Colemak motions in config.keymaps.
	vim.g.VM_custom_motions = {
		n = "h",
		i = "l",
		u = "k",
		e = "j",
		N = "0",
		I = "$",
		h = "e",
	}

	vim.g.VM_maps = {
		i = "k",
		I = "K",
		["Find Under"] = "<C-k>",
		["Find Subword Under"] = "<C-k>",

		-- Free n and N for moving left and jumping to the start of the line.
		["Find Next"] = "",
		["Find Prev"] = "",
		["Remove Region"] = "q",
		["Skip Region"] = "<C-n>",
		Undo = "l",
		Redo = "<C-r>",
	}

	vim.keymap.set("n", "<leader>sa", "<Plug>(VM-Select-All)", { desc = "Select all occurrences of the word" })
	vim.keymap.set("x", "<leader>sa", "<Plug>(VM-Visual-All)", { desc = "Select all occurrences of the selection" })
end

return {
	"mg979/vim-visual-multi",
	init = setup_multicursors,
}
