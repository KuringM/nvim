-- https://github.com/mbbill/undotree
-- The undo history visualizer for VIM

return {
	"mbbill/undotree",
	cmd = "UndotreeToggle",
	keys = { { "L", "<Cmd>UndotreeToggle<CR>", desc = "Toggle undo history" } },
	init = function()
		vim.g.undotree_DiffAutoOpen = 1
		vim.g.undotree_SetFocusWhenToggle = 1
		vim.g.undotree_ShortIndicators = 1
		vim.g.undotree_WindowLayout = 2
		vim.g.undotree_DiffpanelHeight = 8
		vim.g.undotree_SplitWidth = 24

		-- Undotree calls this Vimscript hook each time it creates a tree buffer.
		vim.cmd([[
			function! g:Undotree_CustomMap()
				nmap <buffer> u <Plug>UndotreeNextState
				nmap <buffer> e <Plug>UndotreePreviousState
				nmap <buffer> U 5<Plug>UndotreeNextState
				nmap <buffer> E 5<Plug>UndotreePreviousState
			endfunction
		]])
	end,
}
