-- https://github.com/numToStr/Comment.nvim
-- :brain: :muscle: // Smart and powerful comment plugin for neovim. Supports treesitter, dot repeat, left-right/up-down motions, hooks, and more

return {
	"numToStr/Comment.nvim",
	config = function()
		require("Comment").setup()

		-- Allow remapping so these shortcuts use Comment.nvim's count and selection handling.
		vim.keymap.set("n", "<leader>c", "gcc", { remap = true, desc = "Toggle line comment" })
		vim.keymap.set("v", "<leader>c", "gc", { remap = true, desc = "Toggle comments on selected lines" })
	end,
}
