local web_filetypes = require("core.filetypes").web
local formatter_config_dir = vim.fn.stdpath("config") .. "/formatters"

local formatters_by_ft = {
	lua = { "stylua" },
	python = { "black" },
	c = { "clang-format" },
	json = { "prettier" },
	jsonc = { "prettier" },
	markdown = { "prettier" },
	sh = { "shfmt" },
	tex = { "latexindent" },
	php = { "pint" },
	sql = { "pg_format" },
	qml = { "qmlformat" },
}

for _, filetype in ipairs(web_filetypes.all) do
	formatters_by_ft[filetype] = { "prettier" }
end

return {
	"stevearc/conform.nvim",
	version = "v9.1.0",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = {
		-- 対応言語は導入済みのLSPサーバに合わせて設定
		--pyright/texlab/marksmanにはフォーマット機能がないためconformで代替
		formatters_by_ft = formatters_by_ft,
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback", -- formatters_by_ftに未定義のftはLSPのフォーマット機能にフォールバック
		},
		formatters = {
			stylua = {
				prepend_args = { "--config-path", formatter_config_dir .. "/stylua.toml" },
			},
			["clang-format"] = {
				args = {
					"--style=file:" .. formatter_config_dir .. "/.clang-format",
					"--assume-filename",
					"$FILENAME",
				},
			},
			prettier = {
				prepend_args = { "--config", formatter_config_dir .. "/prettier.json" },
			},
			latexindent = {
				prepend_args = { "-g", "/dev/null" },
			},
			pint = {
				args = { "--config", formatter_config_dir .. "/pint.json", "$FILENAME" },
			},
			qmlformat = {
				-- ArchのQT6はPATH外にあるため、フルパスで指定する
				command = "/usr/lib/qt6/bin/qmlformat",
			},
		},
	},
}
