return {
	-- https://github.com/iamcco/markdown-preview.nvim
	-- markdown preview plugin for (neo)vim
	{
		"iamcco/markdown-preview.nvim",
		ft = "markdown",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && yarn install",
		init = function()
			vim.g.mkdp_auto_close = 0
			vim.g.mkdp_images_path = "./Accessory"
			vim.g.mkdp_preview_options = {
				mkit = vim.empty_dict(),
				katex = vim.empty_dict(),
				uml = vim.empty_dict(),
				maid = vim.empty_dict(),
				sequence_diagrams = vim.empty_dict(),
				flowchart_diagrams = vim.empty_dict(),
				toc = vim.empty_dict(),
				disable_sync_scroll = 0,
				sync_scroll_type = "middle",
				hide_yaml_meta = 1,
				content_editable = false,
				disable_filename = 0,
			}
		end,
	},

	-- https://github.com/dhruvasagar/vim-table-mode
	-- VIM Table Mode for instant table creation.
	{
		"dhruvasagar/vim-table-mode",
		ft = { "text", "markdown" },
		cmd = "TableModeToggle",
		keys = { { "<leader>tm", "<Cmd>TableModeToggle<CR>", desc = "Toggle table mode" } },
		init = function()
			vim.g.table_mode_cell_text_object_i_map = "k<Bar>"
		end,
	},

	-- https://github.com/mzlogin/vim-markdown-toc
	-- A vim 7.4+ plugin to generate table of contents for Markdown files.
	{
		"mzlogin/vim-markdown-toc",
		ft = "markdown",
		init = function()
			vim.g.vmt_cycle_list_item_markers = 1
			vim.g.vmt_fence_text = "TOC"
			vim.g.vmt_fence_closing_text = "/TOC"
		end,
	},

	-- https://github.com/bullets-vim/bullets.vim
	-- 🔫 Bullets.vim is a Vim/NeoVim plugin for automated bullet lists.
	{
		"bullets-vim/bullets.vim",
		ft = { "markdown", "text" },
	},

	-- https://github.com/preservim/vim-markdown
	-- Markdown Vim Mode
	{
		"preservim/vim-markdown",
		ft = "markdown",
		init = function()
			-- VimTeX math zones drive context-sensitive UltiSnips expansions.
			vim.g.vim_markdown_math = 1
			vim.g.markdown_recommended_style = 0
		end,
	},

	-- https://github.com/KuringM/md2html-nvim
	-- A lightweight Markdown → HTML converter for Neovim, with built-in MathJax support.
	{
		"KuringM/md2html-nvim",
		ft = "markdown",
		cmd = "MdToHtml",
	},
}
