return {
	"catgoose/nvim-colorizer.lua",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		options = {
			parsers = {
				-- Blue や red などの色の単語はハイライトせず、16進数コードのみ対象にする
				names = { enable = false },
				hex = {
					default = true,
					hash_aarrggbb = true,
					rrggbbaa = false,
				},
			},
		},
	},
}
