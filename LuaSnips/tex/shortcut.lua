local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta

local helpers = require("luasnip-helper-funcs")
local in_math = helpers.in_mathzone

return {
	s(
		{ trig = "fu", desc = "Function f(x)", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		fmta([[ <> ( <>) ]], { i(1, "f"), i(2, "x") })
	),

	s(
		{ trig = "der", desc = "Derivative f'(x)", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		fmta([[ <>'( <>) ]], { i(1, "f"), i(2, "x") })
	),

	s(
		{ trig = "sn", desc = "sequence {x_n}", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		fmta([[ \{ <>_n \} ]], { i(1, "x") })
	),

	s(
		{ trig = "jx", desc = "0 < |x - x₀| < δ", wordTrig = false, condition = in_math },
		t([[ 0 < \mid x - x_0 \mid < \delta ]])
	),

	s(
		{ trig = "jx1", desc = "|xₙ - a| < ε", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		t([[ \mid x_n - a \mid < \varepsilon ]])
	),

	s(
		{ trig = "jx2", desc = "|f(x) - A| < ε", wordTrig = false, snippetType = "autosnippet" },
		fmt([[ \mid f(x) - {} \mid < {} ]], { i(1, "A"), i(2, "\\varepsilon") })
	),

	s(
		{ trig = "set", desc = "set {}", wordTrig = false, snippetType = "autosnippet", condition = in_math },
		fmta([[ \{ <> \} ]], { i(1) })
	),
}
