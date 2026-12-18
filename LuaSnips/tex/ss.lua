local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta

local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual
local in_math = helpers.in_mathzone

return {
	s(
		{
			trig = "(%a)(%d)",
			desc = "Auto subscript single digit",
			regTrig = true,
			wordTrig = false,
			snippetType = "autosnippet",
			condition = in_math,
		},
		f(function(_, snip)
			return snip.captures[1] .. "_" .. snip.captures[2]
		end, {})
	),

	s(
		{
			trig = "(%a)_(%d%d)",
			regTrig = true,
			wordTrig = false,
			snippetType = "autosnippet",
			condition = in_math,
			desc = "Auto subscript double digit",
		},
		f(function(_, snip)
			return snip.captures[1] .. "_{" .. snip.captures[2] .. "}"
		end, {})
	),

	s(
		{ trig = "__", desc = "manual subscript", wordTrig = false, snippetType = "autosnippet" },
		fmta([[_{<>}]], { i(1) })
	),

	s(
		{ trig = "sr", desc = "squared ^2", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		t("^2")
	),

	s({ trig = "cu", desc = "cubed ^3", wordTrig = false, snippetType = "autosnippet", condition = in_math }, t("^3")),

	s(
		{ trig = "ss", desc = "superscript", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		fmta([[^{<>}]], { i(1) })
	),

	s({
		trig = "sd",
		desc = "Derivative: y^{(n)}",
		wordTrig = false,
		snippetType = "autosnippet",
		condition = in_math,
	}, fmta([[^{(<>)}]], { i(1) })),

	s(
		{ trig = "sq", desc = "sqrt", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\sqrt{<>}]], { d(1, get_visual) })
	),

	s(
		{ trig = "st", desc = "nth root", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\sqrt[<>]{<>}]], { i(1), d(2, get_visual) })
	),
}
