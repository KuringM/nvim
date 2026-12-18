-- https://github.com/kevinhwang91/nvim-ufo
-- Not UFO in the sky, but an ultra fold in Neovim.

local function fold_text(chunks, first, last, width, truncate)
	local suffix = (" 󰁂 %d "):format(last - first)
	local remaining = width - vim.fn.strdisplaywidth(suffix)

	-- Prefer the hidden line count when the window is too narrow for the icon.
	if remaining < 0 then
		return { { truncate(tostring(last - first), math.max(width, 0)), "MoreMsg" } }
	end

	local result = {}
	for _, chunk in ipairs(chunks) do
		if remaining == 0 then
			break
		end

		local size = vim.fn.strdisplaywidth(chunk[1])
		if size > remaining then
			-- A wide character may leave one unused display cell.
			local text = truncate(chunk[1], remaining)
			local padding = remaining - vim.fn.strdisplaywidth(text)
			result[#result + 1] = { text .. string.rep(" ", padding), chunk[2] }
			break
		end

		result[#result + 1] = chunk
		remaining = remaining - size
	end

	result[#result + 1] = { suffix, "MoreMsg" }
	return result
end

local function preview_or_hover()
	if require("ufo").peekFoldedLinesUnderCursor() then
		return
	end

	-- Request hover information from only one provider.
	local clients = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/hover" })
	if #clients > 0 then
		vim.lsp.buf.hover()
	elseif vim.fn.exists("*CocActionAsync") == 1 and vim.fn["coc#rpc#ready"]() == 1 then
		vim.fn.CocActionAsync("definitionHover")
	end
end

local function setup_fold()
	local ufo = require("ufo")
	local map = vim.keymap.set

	-- config.options sets the initial fold level for all windows.
	vim.opt.foldcolumn = "1"
	vim.opt.foldenable = true
	vim.opt.fillchars:append({ eob = " ", fold = " ", foldopen = "", foldsep = " ", foldclose = "" })

	ufo.setup({ fold_virt_text_handler = fold_text })

	map("n", "zR", ufo.openAllFolds, { desc = "Open all folds" })
	map("n", "zM", ufo.closeAllFolds, { desc = "Close all folds" })
	map("n", "zr", ufo.openFoldsExceptKinds, { desc = "Open folds except excluded kinds" })
	map("n", "zk", preview_or_hover, { desc = "Preview fold or show hover information" })
end

return {
	"kevinhwang91/nvim-ufo",
	dependencies = {
		-- https://github.com/kevinhwang91/promise-async
		-- Promise & Async in Lua
		"kevinhwang91/promise-async",
	},
	config = setup_fold,
}
