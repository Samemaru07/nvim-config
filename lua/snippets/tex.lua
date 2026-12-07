local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
	-- \SI{値}{単位}: 値 → 単位 → 末尾の順にカーソルが移動する
	s({ trig = "\\SI", name = "SI", desc = "siunitx: quantity with unit" }, {
		t("\\SI{"),
		i(1),
		t("}{"),
		i(2),
		t("}"),
		i(0),
	}),
	-- \si{単位}: 単位 → 末尾の順にカーソルが移動する
	s({ trig = "\\si", name = "si", desc = "siunitx: unit only" }, {
		t("\\si{"),
		i(1),
		t("}"),
		i(0),
	}),
}
