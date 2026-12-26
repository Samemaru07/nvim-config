return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "saghen/blink.cmp" },
	config = function()
		local project = require("core.project")
		local web_filetypes = require("core.filetypes").web
		local tailwind_filetypes = vim.deepcopy(web_filetypes.markup)
		vim.list_extend(tailwind_filetypes, web_filetypes.react)

		local capabilities = require("blink.cmp").get_lsp_capabilities()

		-- 全てのLSPサーバに共通適用
		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		-- プロジェクトマーカがない単発スクリプトは、ファイル自身のディレクトリをルートにする。
		vim.lsp.config("pyright", {
			root_dir = function(bufnr, on_dir)
				local fname = vim.api.nvim_buf_get_name(bufnr)
				local root = project.find_python_root(fname)
				on_dir(root or vim.fs.dirname(fname))
			end,
		})

		vim.lsp.config("tailwindcss", {
			filetypes = tailwind_filetypes,
		})

		vim.lsp.config("qmlls", {
			cmd = { "/usr/lib/qt6/bin/qmlls", "-E" },
		})
		vim.lsp.enable("qmlls")

		vim.diagnostic.config({
			virtual_text = true,
			virtual_lines = false,
		})
	end,
}
