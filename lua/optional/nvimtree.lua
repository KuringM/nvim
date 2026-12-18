-- https://github.com/nvim-tree/nvim-tree.lua
-- A file explorer tree for neovim written in lua

local map = vim.keymap.set

return {
	"nvim-tree/nvim-tree.lua",
	cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
	init = function()
		map("n", "tt", ":NvimTreeFindFile<CR>", { silent = true })
	end,
	config = function()
		-- disable netrw at the very start of your init.lua
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		-- optionally enable 24-bit colour
		vim.opt.termguicolors = true
		require("nvim-tree").setup({
			on_attach = function(bufnr)
				local api = require("nvim-tree.api")

				local function opts(desc)
					return { desc = "nvim-tree: " .. desc, buffer = bufnr, silent = true, nowait = true }
				end

				-- default mappings
				-- api.config.mappings.default_on_attach(bufnr)
				--
				local function smart_edit_or_cd()
					local node = api.tree.get_node_under_cursor()
					if not node then
						return
					end

					if node.type == "directory" then
						api.tree.change_root_to_node()
					elseif node.type == "file" then
						api.node.open.edit()
					end
				end
				map("n", "i", smart_edit_or_cd, opts("Open"))
				map("n", "I", api.node.open.vertical, opts("Open in vertical split"))
				map("n", "O", api.node.open.tab, opts("Open in new tab"))
				map("n", "o", api.node.open.edit, opts("Open"))
				map("n", "<CR>", api.node.open.edit, opts("Open"))
				map("n", "<Tab>", api.node.show_info_popup, opts("Action Menu (info)"))
				-- map("n", "tt", api.node.tree.toggle, opts("Action Menu (info)"))
				map("n", "h", api.node.navigate.parent_close, opts("Collapse Node"))
				map("n", "gh", api.tree.collapse_all, opts("Collapse All"))
				map("n", "gl", api.tree.expand_all, opts("Expand Recursive"))
				map("n", "e", api.node.navigate.sibling.next, opts("Next Sibling"))
				-- map("n", "E", api.node.navigate.sibling.last, opts("Last Sibling"))
				map("n", "u", api.node.navigate.sibling.prev, opts("Prev Sibling"))
				map("n", "U", api.node.navigate.sibling.first, opts("First Sibling"))
				map("n", "n", api.node.navigate.parent, opts("Go to Parent"))
				map("n", "a", api.fs.create, opts("Add File"))
				map("n", "k", api.fs.create, opts("Add File"))
				map("n", "M", api.fs.create, opts("Add Directory"))
				map("n", "cw", api.fs.rename, opts("Rename"))
				map("n", "dD", api.fs.remove, opts("Delete Forever"))
				map("n", "dd", api.fs.cut, opts("Cut File"))
				map("n", "yy", api.fs.copy.node, opts("Copy File"))
				map("n", "pp", api.fs.paste, opts("Paste File"))
				map("n", "yp", api.fs.copy.absolute_path, opts("Copy Absolute Path"))
				map("n", "yn", api.fs.copy.filename, opts("Copy Filename"))
				map("n", ".", api.tree.toggle_hidden_filter, opts("Toggle Dotfiles"))
				map("n", "zh", api.tree.toggle_hidden_filter, opts("Toggle Dotfiles"))
				map("n", "<<", api.node.run.cmd, opts("Git Stage"))
				map("n", ">>", api.node.run.cmd, opts("Git Unstage"))
				map("n", "[c", api.node.navigate.git.prev, opts("Git Prev"))
				map("n", "]c", api.node.navigate.git.next, opts("Git Next"))
				map("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts("Diagnostic Prev"))
				map("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts("Diagnostic Next"))
				map("n", "R", api.tree.reload, opts("Refresh"))
				map("n", "?", api.tree.toggle_help, opts("Help"))
				map("n", "q", api.tree.close, opts("Quit"))
				map("n", "X", api.node.run.system, opts("System Execute"))

			end,
		})
	end,
}
