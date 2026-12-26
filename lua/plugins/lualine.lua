local project = require("core.project")

local function is_ui_buffer()
	return vim.bo.filetype == "alpha" or vim.bo.filetype == "oil"
end

local function is_nonterminal_buffer()
	return vim.bo.buftype ~= "terminal" and not is_ui_buffer()
end

local function is_regular_buffer()
	return vim.bo.buftype == "" and not is_ui_buffer()
end

local function get_cwd()
	local cwd = vim.uv.cwd() or vim.fn.getcwd()
	return vim.uv.fs_realpath(cwd) or cwd
end

local function get_root()
	local path = vim.api.nvim_buf_get_name(0)
	local root = path ~= "" and project.find_project_root(path) or nil
	return root and (vim.uv.fs_realpath(root) or root) or get_cwd()
end

local function root_dir()
	local function get()
		local root = get_root()
		if root ~= get_cwd() then
			return vim.fs.basename(root)
		end
	end

	return {
		function()
			local name = get()
			return name and ("󱉭 " .. name) or ""
		end,
		cond = function()
			return is_regular_buffer() and get() ~= nil
		end,
		color = { fg = "#778899" },
	}
end

local function pretty_path(self)
	local path = vim.fn.expand("%:p")
	if path == "" then
		return ""
	end

	path = vim.fn.fnamemodify(path, ":.")
	local dir = vim.fn.fnamemodify(path, ":h")
	local filename = vim.fn.fnamemodify(path, ":t")
	local sep = package.config:sub(1, 1)
	local dir_part = dir ~= "." and (dir .. sep) or ""

	local section = self and self.options and self.options.section or "c"
	local normal_hl = "lualine_" .. section .. "_normal"
	local file_hl = vim.bo.modified and "MatchParen" or "Bold"
	local result = dir_part .. "%#" .. file_hl .. "#" .. filename .. "%#" .. normal_hl .. "#"

	if vim.bo.readonly or not vim.bo.modifiable then
		result = result .. " 󰌾 "
	end
	return result
end

local mode_colors = {
	n = "#7e9cd8",
	i = "#98bb6c",
	v = "#957fb8",
	V = "#957fb8",
	["\22"] = "#957fb8",
	R = "#e46876",
	c = "#e6c384",
}

local function mode_color()
	local mode = vim.api.nvim_get_mode().mode
	return { fg = "#1f1f28", bg = mode_colors[mode] or "#727169", gui = "bold" }
end

local sub_color = { fg = "#dcd7ba", bg = "#54546d" }
local progress_color = { fg = "#dcd7ba", bg = "#727169" }

return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			theme = "kanagawa",
			globalstatus = true,
			disabled_filetypes = { "alpha" },
			component_separators = { left = "\u{e0b1}", right = "\u{e0b3}" },
			section_separators = { left = "\u{e0b0}", right = "\u{e0b2}" },
			refresh = {
				events = {
					"WinEnter",
					"BufEnter",
					"BufWritePost",
					"SessionLoadPost",
					"FileChangedShellPost",
					"VimResized",
					"Filetype",
					"CursorMoved",
					"CursorMovedI",
					"ModeChanged",
					"RecordingEnter",
					"RecordingLeave",
					"DiagnosticChanged",
				},
			},
		},
		sections = {
			lualine_a = {
				{
					"mode",
					separator = { right = "\u{e0b0}" },
					cond = is_nonterminal_buffer,
					color = mode_color,
				},
			},
			lualine_b = {
				{
					"branch",
					separator = { right = "\u{e0b0}" },
					cond = is_nonterminal_buffer,
					color = sub_color,
				},
			},
			lualine_c = {
				root_dir(),
				{
					"filetype",
					cond = is_regular_buffer,
					icon_only = true,
					separator = "",
					padding = { left = 1, right = 0 },
				},
				{
					pretty_path,
					cond = is_regular_buffer,
				},
			},
			lualine_x = {
				{
					function()
						return "󰑋 " .. vim.fn.reg_recording()
					end,
					cond = function()
						return vim.fn.reg_recording() ~= ""
					end,
					color = { fg = "#f38ba8", gui = "bold" },
				},
				{
					"diff",
					cond = is_regular_buffer,
					symbols = { added = "\u{f0fe} ", modified = "\u{f14b} ", removed = "\u{f146} " },
					source = function()
						local s = vim.b.gitsigns_status_dict
						return s and { added = s.added, modified = s.changed, removed = s.removed } or nil
					end,
				},
				{
					"diagnostics",
					cond = is_regular_buffer,
					sections = { "error", "warn", "info", "hint" },
					always_visible = false,
					colored = true,
					symbols = {
						error = "\u{f057} ",
						warn = "\u{f071} ",
						hint = "\u{f0eb} ",
						info = "\u{f05a} ",
					},
				},
				{
					"filetype",
					cond = is_regular_buffer,
				},
			},
			lualine_y = {
				{
					"progress",
					cond = is_nonterminal_buffer,
					color = progress_color,
					separator = { left = "\u{e0b2}" },
				},
			},
			lualine_z = {
				{
					"location",
					cond = is_regular_buffer,
					color = sub_color,
					separator = { left = "\u{e0b2}" },
				},
			},
		},
	},
}
