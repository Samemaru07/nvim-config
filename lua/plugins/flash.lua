-- バッファ内の単語へラベルでジャンプする。f / F / t / T も強化される
return {
	"folke/flash.nvim",
	event = "VeryLazy", -- f / F / t / T の強化を起動直後から有効にするため
	opts = {},
	keys = {
		{
			"s",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump()
			end,
			desc = "Flash",
		},
	},
}
