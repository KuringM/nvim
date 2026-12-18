-- https://github.com/pechorin/any-jump.vim
-- Jump to any definition and references 👁 IDE madness without overhead 🚀

return {
	"pechorin/any-jump.vim",
	init = function()
		-- AnyJump registers its default mappings when the Vimscript is sourced.
		vim.g.any_jump_disable_default_keybindings = true
		vim.g.any_jump_window_width_ratio = 0.9
		vim.g.any_jump_window_height_ratio = 0.9
	end,
	keys = {
		{ "j", "<Cmd>AnyJump<CR>", mode = "n", desc = "Find definitions and references for the word under the cursor" },
		-- Use : to leave Visual mode and update the selection marks before searching.
		{ "j", ":AnyJumpVisual<CR>", mode = "x", desc = "Find definitions and references for the selection" },
	},
}
