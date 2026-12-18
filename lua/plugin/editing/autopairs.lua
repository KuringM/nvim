-- https://github.com/windwp/nvim-autopairs
-- autopairs for neovim written in lua

local delimiters = { "()", "[]", "{}", '""', "''" }

local function space_rules()
	local Rule = require("nvim-autopairs.rule")
	local cond = require("nvim-autopairs.conds")
	local empty, padded = {}, {}

	-- Pairing uses a one-based insertion column. Deletion uses the zero-based cursor column.
	local space = Rule(" ", " ")
		:with_pair(function(opts)
			return empty[opts.line:sub(opts.col - 1, opts.col)] == true
		end)
		:with_del(function(opts)
			return padded[opts.line:sub(opts.col - 1, opts.col + 2)] == true
		end)
		:with_move(cond.none())
		:with_cr(cond.none())

	local rules = { space }
	for _, pair in ipairs(delimiters) do
		local open, close = pair:sub(1, 1), pair:sub(2)
		empty[pair] = true
		padded[open .. "  " .. close] = true

		-- Skip the closing delimiter or remove both spaces before splitting the pair.
		rules[#rules + 1] = Rule(open .. " ", " " .. close)
			:with_pair(cond.none())
			:with_move(function(opts)
				return opts.char == close
			end)
			:with_del(cond.none())
			:use_key(close)
			:replace_map_cr(function()
				return "<C-c>2xi<CR><C-c>O"
			end)
	end
	return rules
end

local function confirm_or_newline()
	local ok, visible = pcall(vim.fn["coc#pum#visible"])
	if ok and visible == 1 then
		return vim.fn["coc#pum#confirm"]()
	end
	return require("nvim-autopairs").autopairs_cr()
end

local function setup_autopairs(_, opts)
	local autopairs = require("nvim-autopairs")
	autopairs.setup(opts)
	autopairs.add_rules(space_rules())

	-- Both providers return encoded key sequences.
	vim.keymap.set("i", "<CR>", confirm_or_newline, {
		expr = true,
		replace_keycodes = false,
		desc = "Confirm CoC completion or insert a newline",
	})
end

return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	opts = { map_cr = false },
	config = setup_autopairs,
}
