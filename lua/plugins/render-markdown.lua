return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"echasnovski/mini.icons",
	},
	opts = {
		html = {
			comment = {
				-- 編集中にコメントの存在を見落とさないようにするため
				conceal = false,
			},
		},
	},
}
