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
local ou = helpers.only_unescaped

return {
	s(
		{ trig = "tc", desc = "color text", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\textcolor{<>}{<>}]], { i(2, "red"), i(1) })
	),
	s(
		{ trig = "cbo", desc = "colorbox text", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\colorbox{#FEFDD3}{\textcolor{black}{$ <> $}}]], { d(1, get_visual) })
	),
	s(
		{ trig = "te", desc = "text in math", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\text{<>}]], { i(1) })
	),
	s(
		{ trig = "tbf", desc = "bold text", wordTrig = true, snippetType = "autosnippet" },
		fmta([[\textbf{<>}]], { i(1) })
	),
	s(
		{ trig = "pb", desc = "poor man's bold", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\pmb{<>}]], { i(1) })
	),
	s(
		{
			trig = "mm(%a)",
			regTrig = true,
			wordTrig = false,
			snippetType = "autosnippet",
			condition = ou("mm", in_math),
		},
		fmta([[\mathrm{<>}]], {
			f(function(_, snip)
				return snip.captures[1]
			end),
		})
	),
	s(
		{ trig = "mb", desc = "mathbb", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\mathbb{<>}]], { i(1) })
	),
	s(
		{ trig = "mop", desc = "mathop", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\mathop{<>}]], { i(1) })
	),
	s(
		{ trig = "ds", desc = "displaystyle", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		t([[\displaystyle]])
	),
	s(
		{ trig = "ens", desc = "enspace", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		t([[\enspace]])
	),
	s(
		{ trig = "lr", desc = "\\left...\\right", wordTrig = true,  condition = in_math },
		fmta([[\left <> \right]], { i(1) })
	),
	s(
		{ trig = "lrp", desc = "left()", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\left( <> \right)]], { i(1) })
	),
	s(
		{ trig = "lrb", desc = "left[]", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\left[ <> \right] ]], { i(1) })
	),
	s(
		{ trig = "lrh", desc = "left{}", wordTrig = true, snippetType = "autosnippet", condition = in_math },
		fmta([[\left{ <> \right}]], { i(1) })
	),
}
