local M = {}

function M.setup()
	local map = vim.keymap.set
	local opts = { silent = true }
	local notify = require("core.keymaps.notify")
	local messages = require("data.messages")

	local function format_and_save(on_complete)
		local bufnr = vim.api.nvim_get_current_buf()
		local conform = require("conform")

		conform.format({ quiet = true, bufnr = bufnr, timeout_ms = 5000 }, function(err)
			vim.schedule(function()
				if not vim.api.nvim_buf_is_valid(bufnr) then
					return
				end

				if err and not err:find("No formatters available") then
					vim.fn.setqflist({}, " ", {
						title = "Conform",
						items = { { text = "Conform: " .. err, type = "E" } },
					})
					vim.cmd("copen")
				elseif vim.fn.getqflist({ title = 0 }).title == "Conform" then
					vim.fn.setqflist({}, "r", { title = "", items = {} })
					vim.cmd("cclose")
				end

				if vim.api.nvim_buf_get_name(bufnr) ~= "" then
					vim.api.nvim_buf_call(bufnr, function()
						vim.cmd("noautocmd write")
					end)
				end

				local ft = vim.api.nvim_get_option_value("filetype", { buf = bufnr })
				if ft == "tex" or ft == "latex" or ft == "bib" then
					local ok, info = pcall(vim.api.nvim_buf_get_var, bufnr, "vimtex")
					if ok and type(info) == "table" and type(info.compiler) == "table" then
						vim.api.nvim_buf_call(bufnr, function()
							if info.compiler.status ~= 2 then
								vim.cmd("VimtexCompile")
							end
						end)
					end
				end

				if on_complete then
					on_complete()
				end
			end)
		end)
	end

	map({ "n", "i", "v" }, "<C-s>", format_and_save, opts)

	map({ "n", "v" }, "<leader>sq", function()
		format_and_save(function()
			if vim.api.nvim_buf_is_valid(0) then
				vim.cmd("bdelete")
			end
		end)
	end, opts)

	map("n", "p", function()
		local reg = vim.v.register
		local count = vim.v.count1
		local text = vim.fn.getreg(reg)
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('noautocmd silent! normal! "' .. reg .. count .. "p")
		vim.o.shortmess = old_shortmess
		notify.random(messages.paste, vim.log.levels.INFO, notify.lines_str(text))
	end, opts)

	map("x", "p", function()
		local reg = vim.v.register
		local text = vim.fn.getreg(reg)
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('noautocmd silent! normal! "' .. reg .. "P")
		vim.o.shortmess = old_shortmess
		notify.random(messages.paste, vim.log.levels.INFO, notify.lines_str(text))
	end, opts)

	map("n", "dd", function()
		local current_line_text = vim.api.nvim_get_current_line()
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('silent! normal! "_dd')
		vim.o.shortmess = old_shortmess
		notify.random(messages.delete, vim.log.levels.WARN, notify.lines_str(current_line_text))
	end, opts)

	local function cut_line()
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('noautocmd silent! normal! "+dd')
		vim.o.shortmess = old_shortmess
		notify.random(messages.cut, vim.log.levels.WARN, "1行")
	end

	map("n", "<leader>x", cut_line, opts)
	map("n", "xx", cut_line, opts)

	map("x", "d", function()
		local n = math.abs(vim.fn.line("v") - vim.fn.line(".")) + 1
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('noautocmd silent! normal! "_d')
		vim.o.shortmess = old_shortmess
		notify.random(messages.delete, vim.log.levels.WARN, n .. "行")
	end, opts)

	map("x", "x", function()
		local old_shortmess = vim.o.shortmess
		vim.o.shortmess = old_shortmess .. "A"
		vim.cmd('noautocmd silent! normal! "+d')
		vim.o.shortmess = old_shortmess
		notify.random(messages.cut, vim.log.levels.WARN, notify.lines_str(vim.fn.getreg("+")))
	end, opts)

	map({ "n", "x" }, "c", '"_c', opts)
	map("n", "C", '"_C', opts)
	map("n", "s", '"_s', opts)
	map("n", "S", '"_S', opts)
	map("n", "D", '"_D', opts)

	map({ "n", "v" }, "<C-a>", function()
		vim.cmd("normal! ggVG")
	end, opts)

	map({ "n", "v" }, "<leader>c<Up>", "ddkP", opts)
	map({ "n", "v" }, "<leader>c<Down>", "ddp", opts)
	map({ "n", "v" }, "<leader>cu", "yypk", opts)
	map({ "n", "v" }, "<leader>cd", "yyp", opts)

	map("n", "+", "<C-a>", opts)
	map("n", "-", "<C-x>", opts)
	map({ "n", "v" }, "<S-e>", "%", opts)

	map({ "n", "v" }, "<leader><Up>", ":m .-2<CR>==", opts)
	map({ "n", "v" }, "<leader><Down>", ":m .+1<CR>==", opts)
	map("v", "<leader><Up>", ":m '<-2<CR>gv=gv", opts)
	map("v", "<leader><Down>", ":m '>+1<CR>gv=gv", opts)

	map("n", "<leader>w", "ysiw", { remap = true, desc = "Surround Word" })
	map("n", "<leader>W", "yss", { remap = true, desc = "Surround Line" })
	map("n", "<leader>dq", "dsq", { remap = true, desc = "Delete Quotes" })
	map("n", "<leader>cq", "csq", { remap = true, desc = "Change Quote to ()" })

	vim.api.nvim_create_user_command("HexToggle", function()
		if vim.b.is_hex then
			vim.cmd("%!xxd -r")
			vim.b.is_hex = false
		else
			vim.cmd("%!xxd")
			vim.b.is_hex = true
		end
	end, { desc = "Toggle Hex View", force = true })
end

return M
