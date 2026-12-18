-- https://github.com/neoclide/coc.nvim
-- Nodejs extension host for vim & neovim, load extensions like VSCode and host language servers.

local map = vim.keymap.set

-- Show documentation in a preview window.
local function setup_docs()
	local function is_nvim_config_lua()
		return vim.bo.filetype == "lua" and vim.api.nvim_buf_get_name(0):find(vim.fn.stdpath("config"), 1, true)
	end
	function _G.show_docs()
		local cw = vim.fn.expand("<cword>")
		if
			vim.bo.filetype == "help"
			or vim.bo.filetype == "vim"
			or (vim.bo.filetype == "lua" and is_nvim_config_lua())
		then
			vim.api.nvim_command("h " .. cw)
		elseif vim.fn.exists(":CocActionAsync") == 2 and vim.api.nvim_eval("coc#rpc#ready()") then
			vim.fn.CocActionAsync("doHover")
		else
			vim.api.nvim_command("!" .. vim.o.keywordprg .. " " .. cw)
		end
	end
	map("n", "<leader>h", "<CMD>lua _G.show_docs()<CR>", { silent = true, desc = "Show documentation" })
end

local function coc_cfgs()
	vim.g.coc_global_extensions = {
		"coc-explorer",
		"coc-clangd",
		"coc-css",
		"coc-html",
		"coc-json",
		"coc-lua",
		"coc-snippets",
		"coc-translator",
		"coc-vimlsp",
		"coc-vimtex",
		"coc-yaml",
		-- "coc-ds-pinyin-lsp",
	}

	vim.opt.backup = false
	vim.opt.writebackup = false
	vim.opt.updatetime = 300
	vim.opt.signcolumn = "yes"

	function _G.check_back_space() -- Autocomplete
		local col = vim.fn.col(".") - 1
		return col == 0 or vim.fn.getline("."):sub(col, col):match("%s") ~= nil
	end

	-- Preserve the key codes returned by CoC's Vimscript expressions.
	local next_item = [[coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<TAB>" : coc#refresh()]]
	local prev_item = [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]]
	local confirm = [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]]

	local function completion(key, expr, desc)
		map("i", key, expr, { silent = true, expr = true, replace_keycodes = false, desc = desc })
	end

	completion("<TAB>", next_item, "Next completion or refresh")
	completion("<c-i>", next_item, "Next completion or refresh")
	completion("<S-TAB>", prev_item, "Previous completion or backspace")
	completion("<c-n>", prev_item, "Previous completion or backspace")
	completion("<cr>", confirm, "Confirm completion or insert newline")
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

	map({ "n", "x" }, "<leader>f", "<Plug>(coc-format-selected)", { silent = true, desc = "Format selection" })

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
	vim.api.nvim_create_augroup("CocGroup", {})
	vim.api.nvim_create_autocmd("CursorHold", {
		group = "CocGroup",
		command = "silent call CocActionAsync('highlight')",
		desc = "Highlight symbol under cursor on CursorHold",
	})

	-- Setup formatexpr specified filetype(s)
	vim.api.nvim_create_autocmd("FileType", {
		group = "CocGroup",
		pattern = "typescript,json",
		command = "setl formatexpr=CocAction('formatSelected')",
		desc = "Setup formatexpr specified filetype(s).",
	})

	-- Update signature help on jump placeholder
	vim.api.nvim_create_autocmd("User", {
		group = "CocGroup",
		pattern = "CocJumpPlaceholder",
		command = "call CocActionAsync('showSignatureHelp')",
		desc = "Update signature help on jump placeholder",
	})
	vim.api.nvim_set_hl(0, "CocHintSign", { fg = "#15aabf" })
	vim.api.nvim_set_hl(0, "CocUnusedHighlight", { fg = "#c0c0c0", italic = true })

	setup_docs()
end

return {
	"neoclide/coc.nvim",
	branch = "release",
	dependencies = {
		-- "theniceboy/vim-snippets",
		-- "honza/vim-snippets",
	},
	build = {
		"brew install lua-language-server",
		"brew install bash-language-server",
		"pip3 install pynvim",
	},
	config = coc_cfgs,
}
