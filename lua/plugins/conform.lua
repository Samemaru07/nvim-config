local web_filetypes = require("core.filetypes").web
local formatter_config_dir = vim.fn.stdpath("config") .. "/formatters"
local prettier_config_names = {
	".prettierrc",
	".prettierrc.json",
	".prettierrc.json5",
	".prettierrc.jsonc",
	".prettierrc.yaml",
	".prettierrc.yml",
	".prettierrc.toml",
	".prettierrc.js",
	".prettierrc.cjs",
	".prettierrc.mjs",
	".prettierrc.ts",
	".prettierrc.cts",
	".prettierrc.mts",
	"prettier.config.js",
	"prettier.config.cjs",
	"prettier.config.mjs",
	"prettier.config.ts",
	"prettier.config.cts",
	"prettier.config.mts",
	"package.json",
	"package.yaml",
}

local function find_project_config(filename, names, predicate)
	-- 共通設定を渡す前に、対象ファイルから親ディレクトリへ設定を探す。
	local configs = vim.fs.find(names, {
		path = vim.fs.dirname(filename),
		upward = true,
		type = "file",
	})
	for _, path in ipairs(configs) do
		if not predicate or predicate(path) then
			return path
		end
	end
end

local function has_prettier_package_config(path)
	local contents = vim.fn.readfile(path)
	if vim.fs.basename(path) == "package.yaml" then
		for _, line in ipairs(contents) do
			if line:match("^prettier%s*:") then
				return true
			end
		end
		return false
	end
	local package = vim.json.decode(table.concat(contents, "\n"))
	return type(package) == "table" and package.prettier ~= nil
end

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
				prepend_args = function(_, ctx)
					if find_project_config(ctx.filename, { "stylua.toml", ".stylua.toml" }) then
						return {}
					end
					return { "--config-path", formatter_config_dir .. "/stylua.toml" }
				end,
			},
			["clang-format"] = {
				prepend_args = function(_, ctx)
					if find_project_config(ctx.filename, { ".clang-format", "_clang-format" }) then
						return { "--style=file" }
					end
					return { "--style=file:" .. formatter_config_dir .. "/.clang-format" }
				end,
			},
			prettier = {
				prepend_args = function(_, ctx)
					if find_project_config(ctx.filename, prettier_config_names, function(path)
						local name = vim.fs.basename(path)
						return (name ~= "package.json" and name ~= "package.yaml")
							or has_prettier_package_config(path)
					end) then
						return {}
					end
					return { "--config", formatter_config_dir .. "/prettier.json" }
				end,
			},
			pint = {
				prepend_args = function(_, ctx)
					local config = find_project_config(ctx.filename, { "pint.json" })
					return { "--config", config or formatter_config_dir .. "/pint.json" }
				end,
			},
			latexindent = {
				prepend_args = { "-g", "/dev/null" },
			},
			qmlformat = {
				-- ArchのQT6はPATH外にあるため、フルパスで指定する
				command = "/usr/lib/qt6/bin/qmlformat",
			},
		},
	},
}
