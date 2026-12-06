-- 括弧・クォート等を開いた瞬間，閉じ側を自動挿入する
return {
	"windwp/nvim-autopairs",
	event = "InsertEnter", -- インサートモードに入った瞬間に読み込む
	config = function()
		local npairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")

		npairs.setup({})

		-- texのインライン数式`$...$`を自動で閉じるため、tex系のみ`$`のルールを追加
		npairs.add_rules({
			Rule("$", "$", { "tex", "plaintex" }),
		})
	end,
}
