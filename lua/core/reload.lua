local M = {}

function M.reload()
	for name in pairs(package.loaded) do
		if name:match("^core%.") then
			package.loaded[name] = nil
		end
	end

	require("core.options")
	require("core.keymaps")
	require("core.autocmds")

	vim.notify("Core settings reloaded. Restart Neovim to apply plugin changes.", vim.log.levels.INFO)
end

return M
