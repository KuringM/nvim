-- https://github.com/romus204/tree-sitter-manager.nvim
-- A lightweight Tree-sitter parser manager for Neovim.

local function cli_build_command()
	if vim.fn.executable("tree-sitter") == 0 and vim.fn.executable("brew") == 1 then
		return "brew install tree-sitter-cli"
	end
end

return {
	"romus204/tree-sitter-manager.nvim",
	lazy = false,
	build = cli_build_command(),
	opts = {
		-- Use Neovim's bundled parsers even when another language depends on them.
		assume_installed = {
			"c",
			"lua",
			"markdown",
			"markdown_inline",
			"query",
			"vim",
			"vimdoc",
		},

		-- Install these at startup and fetch other languages on first use.
		ensure_installed = {
			"bash",
			"cpp",
			"css",
			"html",
			"javascript",
			"json",
			"python",
			"toml",
			"typescript",
			"yaml",
		},
		auto_install = true,
	},
}
