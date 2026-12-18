-- https://github.com/neoclide/coc.nvim
-- Nodejs extension host for vim & neovim, load extensions like VSCode and host language servers.

local map = vim.keymap.set

local function show_docs()
	local ft = vim.bo.filetype
	local config = vim.fn.stdpath("config") .. "/"
	if ft == "help" or ft == "vim" or (ft == "lua" and vim.startswith(vim.api.nvim_buf_get_name(0), config)) then
		vim.cmd.help({ args = { vim.fn.expand("<cword>") } })
	elseif #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/hover" }) > 0 then
		vim.lsp.buf.hover()
	elseif vim.fn["coc#rpc#ready"]() == 1 and vim.fn.CocAction("hasProvider", "hover") then
		vim.fn.CocActionAsync("doHover")
	else
		vim.cmd("normal! K")
	end
end

local function next_item()
	if vim.fn["coc#pum#visible"]() == 1 then
		return vim.fn["coc#pum#next"](1)
	end
	local col = vim.fn.col(".") - 1
	if col == 0 or vim.fn.getline("."):sub(col, col):match("%s") then
		return vim.keycode("<Tab>")
	end
	return vim.fn["coc#refresh"]()
end

local function previous_item()
	if vim.fn["coc#pum#visible"]() == 1 then
		return vim.fn["coc#pum#prev"](1)
	end
	return vim.keycode("<BS>")
end

local function setup_coc()
	map("n", "<leader>h", show_docs, { desc = "Show documentation" })

	-- Autopairs owns Enter, including confirmation of the CoC popup.
	local function completion(key, expr, desc)
		map("i", key, expr, { silent = true, expr = true, replace_keycodes = false, desc = desc })
	end

	completion("<TAB>", next_item, "Next completion or refresh")
	completion("<c-i>", next_item, "Next completion or refresh")
	completion("<S-TAB>", previous_item, "Previous completion or backspace")
	completion("<c-n>", previous_item, "Previous completion or backspace")
	map("i", "<c-o>", "<Del>", { silent = true, desc = "Delete next character" })

	map("n", "tt", "<CMD>CocCommand explorer<CR>", { desc = "Open CoC explorer" })
	map("n", "ts", "<Plug>(coc-translator-p)", { desc = "Translate text" })

	local actions = {
		{ "<leader>-", "diagnostic-prev", "Previous diagnostic" },
		{ "<leader>=", "diagnostic-next", "Next diagnostic" },
		{ "gd", "definition", "Go to definition" },
		{ "gy", "type-definition", "Go to type definition" },
		{ "gi", "implementation", "Go to implementation" },
		{ "gr", "references", "Find references" },
		{ "<leader>rn", "rename", "Rename symbol" },
	}

	for _, action in ipairs(actions) do
		local key, command, desc = unpack(action)
		map("n", key, "<Plug>(coc-" .. command .. ")", { silent = true, desc = desc })
	end

	-- Share text objects between Visual and Operator-pending modes.
	local objects = {
		{ "kf", "funcobj-i", "Inner function" },
		{ "af", "funcobj-a", "Around function" },
		{ "kc", "classobj-i", "Inner class" },
		{ "ac", "classobj-a", "Around class" },
	}

	for _, object in ipairs(objects) do
		local key, command, desc = unpack(object)
		map({ "x", "o" }, key, "<Plug>(coc-" .. command .. ")", { silent = true, nowait = true, desc = desc })
	end

	-- Highlight the symbol and its references on a CursorHold event(cursor is idle)
	vim.api.nvim_create_augroup("ConfigCoc", { clear = true })
	vim.api.nvim_create_autocmd("CursorHold", {
		group = "ConfigCoc",
		callback = function()
			if vim.fn["coc#rpc#ready"]() == 1 then
				vim.fn.CocActionAsync("highlight")
			end
		end,
		desc = "Highlight symbol under cursor on CursorHold",
	})

	-- Setup formatexpr specified filetype(s)
	vim.api.nvim_create_autocmd("FileType", {
		group = "ConfigCoc",
		pattern = "typescript,json",
		command = "setl formatexpr=CocAction('formatSelected')",
		desc = "Setup formatexpr specified filetype(s).",
	})

	-- Update signature help on jump placeholder
	vim.api.nvim_create_autocmd("User", {
		group = "ConfigCoc",
		pattern = "CocJumpPlaceholder",
		command = "call CocActionAsync('showSignatureHelp')",
		desc = "Update signature help on jump placeholder",
	})
	vim.api.nvim_set_hl(0, "CocHintSign", { fg = "#15aabf" })
	vim.api.nvim_set_hl(0, "CocUnusedHighlight", { fg = "#c0c0c0", italic = true })
end

return {
	"neoclide/coc.nvim",
	branch = "release",
	init = function()
		vim.g.coc_global_extensions = {
			"coc-explorer", "coc-snippets", "coc-translator", "coc-vimtex",
			"coc-clangd", "coc-css", "coc-html", "coc-json", "coc-lua", "coc-vimlsp", "coc-yaml",
		}
	end,
	config = setup_coc,
}
