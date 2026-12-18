-- https://github.com/stevearc/conform.nvim
-- Lightweight yet powerful formatter plugin for Neovim

local function format()
	require("conform").format({ lsp_format = "fallback" })
end

local function setup_conform(_, opts)
	local conform = require("conform")
	conform.setup(opts)

	vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
		group = vim.api.nvim_create_augroup("ConfigConform", { clear = true }),
		pattern = "*.md",
		desc = "Format unsaved Markdown edits before switching buffers",
		callback = function(event)
			local buf = vim.bo[event.buf]
			if buf.modified and buf.modifiable and vim.fn.mode() == "n" then
				conform.format({ bufnr = event.buf, timeout_ms = 500 })
			end
		end,
	})
end

return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	cmd = "ConformInfo",
	keys = {
		{ [[\f]], format, desc = "Format buffer" },
		{ "<leader>f", format, mode = { "n", "x" }, desc = "Format buffer or selection" },
	},
	opts = {
		format_on_save = function(buf)
			if vim.bo[buf].filetype == "markdown" then
				return { timeout_ms = 500, lsp_format = "fallback" }
			end
		end,
		formatters_by_ft = {
			sh = { "beautysh" },
			bash = { "beautysh" },
			zsh = { "beautysh" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			css = { "prettierd" },
			html = { "injected", "prettierd" },
			json = { "prettierd" },
			jsonc = { "prettierd" },
			lua = { "stylua" },
			rust = { "rustfmt" },
			javascript = { "prettierd" },
			typescript = { "prettierd" },
			javascriptreact = { "prettierd" },
			typescriptreact = { "prettierd" },
			yaml = { "prettierd" },
			go = { "gofumpt", "goimports" },
			python = { "black" },
			markdown = { "injected", "prettierd" },
			tex = { "texfmt" },
		},
		formatters = {
			texfmt = {
				command = "tex-fmt",
				args = { "-s", "-n", "--usetabs", "--tabsize", "1" },
			},
			injected = {
				options = {
					ignore_errors = false,
					lang_to_ft = { bash = "sh", latex = "tex" },
					lang_to_ext = { latex = "tex", markdown = "md" },
				},
			},
		},
	},
	config = setup_conform,
}
