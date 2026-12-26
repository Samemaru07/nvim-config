local M = {}

local function count_lines(text)
	if text == "" then
		return 1
	end

	local nl_count = 0
	for _ in string.gmatch(text, "\n") do
		nl_count = nl_count + 1
	end

	if string.sub(text, -1) == "\n" then
		return nl_count
	else
		return nl_count + 1
	end
end

function M.lines_str(text)
	local n = count_lines(text)
	return n > 1 and n .. "行" or "1行"
end

function M.random(list, level, fmt_arg)
	local selected = list[math.random(1, #list)]
	local msg = fmt_arg and string.format(selected.message, fmt_arg) or selected.message
	vim.notify(msg, level, { title = selected.title })
end

function M.setup()
	local messages = require("data.messages")

	vim.api.nvim_create_autocmd("TextYankPost", {
		group = vim.api.nvim_create_augroup("keymaps-yank-notify", { clear = true }),
		callback = function()
			if vim.v.event.operator ~= "y" then
				return
			end

			local text = table.concat(vim.v.event.regcontents, "\n")
			vim.schedule(function()
				M.random(messages.yank, vim.log.levels.INFO, M.lines_str(text))
			end)
		end,
	})
end

return M
