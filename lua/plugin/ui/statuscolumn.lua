-- https://github.com/luukvbaal/statuscol.nvim
-- Status column plugin that provides a configurable 'statuscolumn' and click handlers.

local max_depth = 8
local markers = {}

-- Cache the formatted cells since the status column is drawn for every visible line.
for depth = 0, max_depth do
	markers[depth] = "%#FoldCol" .. depth .. "# "
end

local function fold_marker(args)
	local depth = vim.fn.foldlevel(args.lnum)
	return markers[math.min(depth, max_depth)] or markers[0]
end

-- Interpolate each RGB channel from the Normal background to its foreground.
local function blend(bg, fg, weight)
	local function channel(scale)
		local start = math.floor(bg / scale) % 256
		local finish = math.floor(fg / scale) % 256
		return math.floor(start + (finish - start) * weight + 0.5)
	end

	return channel(0x10000) * 0x10000 + channel(0x100) * 0x100 + channel(1)
end

local function update_fold_colors()
	local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
	local dark = vim.o.background == "dark"
	local bg = normal.bg or (dark and 0x000000 or 0xffffff)
	local fg = normal.fg or (dark and 0xffffff or 0x000000)

	-- Keep unfolded lines transparent when the theme has no background.
	vim.api.nvim_set_hl(0, "FoldCol0", { bg = normal.bg or "NONE" })
	for depth = 1, max_depth do
		vim.api.nvim_set_hl(0, "FoldCol" .. depth, { bg = blend(bg, fg, depth / max_depth) })
	end
end

local function setup_statuscolumn()
	local builtin = require("statuscol.builtin")

	update_fold_colors()
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("StatusColHighlights", { clear = true }),
		desc = "Rebuild the fold depth gradient for the active theme",
		callback = update_fold_colors,
	})

	require("statuscol").setup({
		relculright = true, -- Right-align the current line number in relative mode.
		segments = {
			{ text = { "%s" }, click = "v:lua.ScSa" },
			{ text = { builtin.lnumfunc, " " }, click = "v:lua.ScLa" },
			{ text = { fold_marker }, click = "v:lua.ScFa" },
		},
	})
end

return {
	"luukvbaal/statuscol.nvim",
	config = setup_statuscolumn,
}
