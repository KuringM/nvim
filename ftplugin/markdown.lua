local colors = require("colors")
local highlight = vim.api.nvim_set_hl

-- Keep the editor's indentation settings for Markdown.
vim.g.markdown_recommended_style = 0

local headings = { colors.red, colors.orange, colors.blue, colors.green_dark, colors.red, colors.purple }
for level, color in ipairs(headings) do
	highlight(0, "markdownH" .. level, { fg = color, bold = true })
end

-- Embedded TeX
for _, name in ipairs({ "texMathZoneTD", "texMathZoneTI", "mkdNonListItemBlock" }) do
	highlight(0, name, { fg = colors.yellow_light })
end

highlight(0, "texMathDelim", { fg = colors.red1 })
highlight(0, "texDelim", { fg = colors.red1 })
highlight(0, "texMathCmd", { fg = colors.gray })

for _, name in ipairs({ "texMathSymbol", "texCmdGreek", "texTabularChar", "texMathStyleConcArg", "texEnvMArgName" }) do
	highlight(0, name, { fg = colors.gray, italic = true })
end

-- Reapply syntax links without accumulating callbacks as files open.
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("MarkdownSyntaxLinks", { clear = true }),
	pattern = "markdown",
	desc = "Link embedded syntax errors to Comment",
	callback = function()
		vim.cmd("highlight! link xmlCommentError Comment")
		vim.cmd("highlight! link cErrInBracket Comment")
	end,
})
