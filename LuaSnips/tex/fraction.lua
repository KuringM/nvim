local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta

local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual
local in_math = helpers.in_mathzone

return {
	s({
		trig = "fr",
		desc = "\frac",
		snippetType = "autosnippet",
		condition = in_math,
	}, fmta([[\frac{<>}{<>}]], { i(1), i(2) })),
	s({
		trig = "/",
		desc = "\frac",
		snippetType = "autosnippet",
		condition = in_math,
	}, fmta([[\frac{<>}{<>}]], { d(1, get_visual), i(2) })),
	s(
		{
			trig = [[([%d\\%a_^{}]+)/]],
			name = "symbol frac",
			desc = "Convert symbol/ to \\frac{symbol}{...}",
			regTrig = true,
			wordTrig = false,
			snippetType = "autosnippet",
			condition = in_math,
		},
		fmta([[\frac{<>}{<>}]], {
			f(function(_, snip)
				return snip.captures[1] or ""
			end, {}),
			i(1),
		})
	),
}
