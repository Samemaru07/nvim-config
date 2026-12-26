local M = {}

function M.setup()
	local map = vim.keymap.set

	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("lsp-attach-keymaps", { clear = true }),
		callback = function(event)
			local buf_opts = { buffer = event.buf }

			map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", buf_opts, { desc = "Go to definition" }))
			map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", buf_opts, { desc = "Find references" }))
			map("n", "<leader>;", function()
				if vim.bo.filetype == "tex" then
					vim.cmd("VimtexTocToggle")
				else
					vim.cmd("Telescope lsp_document_symbols sorting_strategy=ascending")
				end
			end, vim.tbl_extend("force", buf_opts, { desc = "Document Symbols" }))
			map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", buf_opts, { desc = "Hover documentation" }))
			map("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", buf_opts, { desc = "Rename symbol" }))
			map("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", buf_opts, { desc = "Code action" }))
			map("n", "[d", vim.diagnostic.goto_prev, vim.tbl_extend("force", buf_opts, { desc = "Previous diagnostic" }))
			map("n", "]d", vim.diagnostic.goto_next, vim.tbl_extend("force", buf_opts, { desc = "Next diagnostic" }))
		end,
	})
end

return M
