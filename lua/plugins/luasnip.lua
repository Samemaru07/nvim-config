return {
	"L3MON4D3/LuaSnip",
	event = "InsertEnter",
	dependencies = { "rafamadriz/friendly-snippets" },
	config = function()
		require("luasnip.loaders.from_vscode").lazy_load()
		require("luasnip.loaders.from_vscode").load_standalone({
			path = vim.fn.expand("~/project/report-cover_tex/.vscode/report-cover.code-snippets"),
		})
		-- 自作スニペットはファイル名がファイルタイプ名になるローダで読み込むため
		require("luasnip.loaders.from_lua").lazy_load({
			paths = { vim.fn.stdpath("config") .. "/lua/snippets" },
		})
	end,
}
