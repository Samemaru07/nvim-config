local checktime_group = vim.api.nvim_create_augroup("checktime-on-external-change", { clear = true })
local fcitx_group = vim.api.nvim_create_augroup("FcitxOff", { clear = true })
local timer = vim.uv.new_timer()

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose" }, {
	group = checktime_group,
	pattern = "*",
	callback = function()
		if vim.fn.mode() ~= "c" then
			vim.cmd("checktime")
		end
	end,
})

vim.api.nvim_create_autocmd({ "InsertLeave", "CmdlineLeave" }, {
	group = fcitx_group,
	callback = function()
		timer:stop()
		timer:start(
			50,
			0,
			vim.schedule_wrap(function()
				-- 50ms後にまだインサートモード・コマンドラインモードに戻っていなければIMEをオフにする
				local mode = vim.api.nvim_get_mode().mode
				if mode ~= "i" and mode ~= "c" then
					vim.fn.system({ "fcitx5-remote", "-c" })
				end
			end)
		)
	end,
})
