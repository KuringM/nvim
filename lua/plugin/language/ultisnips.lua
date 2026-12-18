-- https://github.com/SirVer/ultisnips
-- UltiSnips - The ultimate snippet solution for Vim. Send pull requests to SirVer/ultisnips!

return {
	"SirVer/ultisnips",
	init = function()
		vim.g.UltiSnipsSnippetDirectories = { "UltiSnips", "UltiSnips/tex" }
		vim.g.UltiSnipsExpandTrigger = "<C-E>"
		vim.g.UltiSnipsJumpForwardTrigger = "<C-E>"
		vim.g.UltiSnipsJumpBackwardTrigger = "<C-U>"
	end,
}
