local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node
local d = ls.dynamic_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep
local conds_expand = require("luasnip.extras.conditions.expand")
local line_begin = conds_expand.line_begin

local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual
local in_math = helpers.in_mathzone
local ou = helpers.only_unescaped

return {
	s({ trig = "nl", desc = "newline", snippetType = "autosnippet" }, t([[\newline]])),
	s({
		trig = "tag",
		desc = "tag",
		wordTrig = true,
		snippetType = "autosnippet",
		condition = ou("tag", in_math),
	}, fmta([[\tag{<>}]], { i(1) })),
	s(
		{
			trig = "eqn",
			desc = "begin{equation}",
			snippetType = "autosnippet",
			condition = line_begin * in_math,
		},
		fmta(
			[[
				\begin{equation}
					\begin{split}
						<>
						&= <>
					\end{split}
				\end{equation}
			]],
			{ d(1, get_visual), i(2) }
		)
	),
	s(
		{
			trig = "al",
			desc = "Align with a number",
			condition = line_begin * in_math,
		},
		fmta(
			[[
				\begin{align}
					<>
				\end{align}
			]],
			{ d(1, get_visual) }
		)
	),
	s(
		{
			trig = "aln",
			desc = "Align without a number",
			condition = line_begin * in_math,
		},
		fmta(
			[[
				\begin{align*}
					<>
				\end{align*}
			]],
			{ d(1, get_visual) }
		)
	),
	s(
		{
			trig = "ald",
			desc = "Align in Embed",
			snippetType = "autosnippet",
			condition = line_begin * in_math,
		},
		fmta(
			[[
				\begin{aligned}
					<>
				\end{aligned}
			]],
			{ d(1, get_visual) }
		)
	),
	s(
		{
			trig = "ca",
			desc = "begin{cases}",
			snippetType = "autosnippet",
			condition = in_math,
		},
		fmta(
			[[
				\begin{cases}
					<>
				\end{cases}
			]],
			{ d(1, get_visual) }
		)
	),
	s(
		{
			trig = "rca",
			desc = "begin{rcases}",
			snippetType = "autosnippet",
			condition = in_math,
		},
		fmta(
			[[
				\begin{rcases}
					<>
				\end{rcases}
			]],
			{ d(1, get_visual) }
		)
	),
	s(
		{
			trig = "mtx",
			desc = "begin{*matrix}",
			snippetType = "autosnippet",
			condition = line_begin * in_math,
		},
		fmta(
			[[
				\begin{<>}
					<>
				\end{<>}
			]],
			{
				c(1, {
					t("matrix"),
					t("pmatrix"),
					t("bmatrix"),
					t("vmatrix"),
				}),
				d(2, get_visual),
				rep(1),
			}
		)
	),
}
