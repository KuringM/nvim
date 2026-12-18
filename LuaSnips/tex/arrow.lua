local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta

local helpers = require("luasnip-helper-funcs")
local in_math = helpers.in_mathzone

return {
	s(
		{ trig = "ora", desc = "overrightarrow", snippetType = "autosnippet" },
		fmta([[\overrightarrow<>]], { i(1) }),
		{ condition = in_math }
	),
	s(
		{ trig = "xra", desc = "xRightarrow", snippetType = "autosnippet" },
		fmta([[\xRightarrow<>]], { i(1) }),
		{ condition = in_math }
	),
	s(
		{ trig = "nra", desc = "nrightarrow", snippetType = "autosnippet" },
		t([[\nrightarrow]]),
		{ condition = in_math }
	),
	s(
		{ trig = "lra", desc = "overrightarrow", snippetType = "autosnippet" },
		t([[\leftrightarrow]]),
		{ condition = in_math }
	),
	s(
		{ trig = "xle", desc = "longequal{...}", snippetType = "autosnippet" },
		fmta([[\xlongequal<>]], { i(1) }),
		{ condition = in_math }
	),
}
