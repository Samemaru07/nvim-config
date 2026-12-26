local M = {}

function M.setup()
	local map = vim.keymap.set
	local opts = { silent = true }

	map("n", "<leader>h", "<C-w>h", opts)
	map("n", "<leader>j", "<C-w>j", opts)
	map("n", "<leader>k", "<C-w>k", opts)
	map("n", "<leader>l", "<C-w>l", opts)

	local resize_maps = {
		["<A-Up>"] = "<cmd>resize +2<CR>",
		["<A-Down>"] = "<cmd>resize -2<CR>",
		["<A-Left>"] = "<cmd>vertical resize -2<CR>",
		["<A-Right>"] = "<cmd>vertical resize +2<CR>",
	}

	for k, cmd in pairs(resize_maps) do
		map({ "n", "i", "v" }, k, "<Esc>" .. cmd .. "i", opts)
		map("n", k, cmd, opts)
		map("t", k, "<C-\\><C-n>" .. cmd .. "i", opts)
	end

	map({ "n", "v" }, "<leader>bv", "<cmd>vsplit<CR>", opts)
	map({ "n", "v" }, "<leader>bh", "<cmd>split<CR>", opts)

	map("n", "<leader>fc", function()
		require("spectre").open()
	end, opts)

	map("n", "<leader>q", "<cmd>Bdelete!<CR>", opts)
	map("n", "zz", "zz", opts)
	map("n", "<leader>.", "<cmd>BufferLineCycleNext<CR>", opts)
	map("n", "<leader>,", "<cmd>BufferLineCyclePrev<CR>", opts)

	for i = 1, 9 do
		map("n", "<leader>" .. i, function()
			require("bufferline").go_to(i, true)
		end, opts)
	end

	map("n", "<leader>rr", function()
		for name, _ in pairs(package.loaded) do
			if name:match("^core") or name:match("^ui") then
				package.loaded[name] = nil
			end
		end
		dofile(vim.fn.stdpath("config") .. "/init.lua")
		vim.notify("Neovim Config Reloaded (Full)!", vim.log.levels.INFO)
	end, opts)

	map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
end

return M
