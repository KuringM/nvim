local colors = require("colors")
local highlight = vim.api.nvim_set_hl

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

highlight(0, "xmlCommentError", { link = "Comment" })
highlight(0, "cErrInBracket", { link = "Comment" })
