return {
	"nvim-treesitter/nvim-treesitter",
	dependencies = { "neovim-treesitter/treesitter-parser-registry" },
	event = { "BufReadPre", "BufNewFile" },
	build = ":TSUpdate",
	config = function()
		local web_filetypes = require("core.filetypes").web

		local parsers = {
			"lua",
			"python",
			"c",
			"latex",
			"markdown",
			"markdown_inline",
			"html",
			"css",
			"typescript",
			"tsx",
			"javascript",
			"bash",
			"php",
			"sql",
		}

		local filetypes = {
			"lua",
			"python",
			"c",
			"tex",
			"markdown",
			"sh",
			"php",
			"sql",
		}
		vim.list_extend(filetypes, web_filetypes.all)

		require("nvim-treesitter").install(parsers)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = filetypes,
			callback = function()
				-- TeXの構文・折り畳み・インデントはvimtexが担当するため、treesitterの設定を適用しない
				if vim.bo.filetype == "tex" then
					return
				end

				vim.treesitter.start()
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
				vim.wo.foldmethod = "expr"
				vim.wo.foldenable = true
				vim.wo.foldlevel = 99
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
