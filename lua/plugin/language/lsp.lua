-- https://github.com/mason-org/mason-lspconfig.nvim
-- Extension to mason.nvim that makes it easier to use lspconfig with mason.nvim.

local function on_attach(event)
	local client = vim.lsp.get_client_by_id(event.data.client_id)
	if not client then
		return
	end

	-- Override CoC navigation only for methods supported in this buffer.
	local function map(method, mode, key, callback, desc)
		if client:supports_method("textDocument/" .. method, event.buf) then
			vim.keymap.set(mode, key, callback, { buffer = event.buf, silent = true, desc = desc })
		end
	end

	local buf = vim.lsp.buf
	map("definition", "n", "gd", buf.definition, "Go to definition")
	map("declaration", "n", "gD", buf.declaration, "Go to declaration")
	map("references", "n", "gr", buf.references, "Find references")
	map("implementation", "n", "gi", buf.implementation, "Go to implementation")
	map("typeDefinition", "n", "gt", buf.type_definition, "Go to type definition")
	map("rename", "n", "<leader>rn", buf.rename, "Rename symbol")
	map("codeAction", { "n", "x" }, "<leader>a", buf.code_action, "Code action")
	map("signatureHelp", "i", "<C-h>", buf.signature_help, "Signature help")
	vim.keymap.set("n", [[\e]], vim.diagnostic.open_float, { buffer = event.buf, desc = "Show diagnostic" })
end

local function setup_diagnostics()
	vim.api.nvim_create_user_command("DisableDiag", function()
		vim.diagnostic.enable(false, { bufnr = 0 })
	end, { desc = "Disable diagnostics for current buffer" })

	vim.api.nvim_create_user_command("EnableDiag", function()
		vim.diagnostic.enable(true, { bufnr = 0 })
	end, { desc = "Enable diagnostics for current buffer" })
	vim.diagnostic.config({
		virtual_text = true,
		update_in_insert = false,
		underline = true,
		severity_sort = true,
		float = {
			border = "rounded",
			source = "always",
		},
		signs = {
			text = {
				[vim.diagnostic.severity.ERROR] = "",
				[vim.diagnostic.severity.WARN] = "",
				[vim.diagnostic.severity.HINT] = "",
				[vim.diagnostic.severity.INFO] = "",
			},
		},
	})
end

local function setup_lsp(_, opts)
	setup_diagnostics()
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("ConfigLsp", { clear = true }),
		callback = on_attach,
	})

	vim.lsp.config("lua_ls", {
		settings = { Lua = { diagnostics = { globals = { "vim" } } } },
	})

	-- Mason enables installed servers and newly completed installs.
	require("mason-lspconfig").setup(opts)
end

return {
	"mason-org/mason-lspconfig.nvim",
	dependencies = {
		-- https://github.com/mason-org/mason.nvim
		-- Portable package manager for Neovim that runs everywhere Neovim runs. Easily install and manage LSP servers, DAP servers, linters, and formatters.
		{ "mason-org/mason.nvim", opts = {} },

		-- https://github.com/neovim/nvim-lspconfig
		-- Quickstart configs for Nvim LSP
		"neovim/nvim-lspconfig",
	},
	opts = {
		ensure_installed = { "lua_ls", "bashls", "pyright", "clangd", "jsonls", "html", "ltex" },
	},
	config = setup_lsp,
}
