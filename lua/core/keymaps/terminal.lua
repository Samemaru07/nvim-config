local M = {}

function M.setup()
	local map = vim.keymap.set
	local opts = { silent = true }
	local lazygit

	map("t", "<C-g>", "<C-\\><C-n>", { silent = true, nowait = true })
	map({ "i", "v", "c", "s", "o" }, "<C-g>", "<Esc>", { silent = true, nowait = true })
	map("n", "<C-g>", "<Nop>", { silent = true, nowait = true })
	map("t", "<C-Right>", "\x1bf")
	map("t", "<C-Left>", "\x1bb")

	map("n", "<leader>g", function()
		if not lazygit then
			local Terminal = require("toggleterm.terminal").Terminal
			lazygit = Terminal:new({
				cmd = "lazygit",
				hidden = true,
				direction = "float",
				close_on_exit = true,
				on_open = function()
					vim.cmd("startinsert!")
				end,
			})
		end
		lazygit:toggle()
	end, opts)
end

return M
