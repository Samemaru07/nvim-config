-- ダッシュボード
return {
	"goolord/alpha-nvim",
	event = "vimEnter",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		local data = require("data.alpha")
		dashboard.section.header.val = vim.split(data.header_art, "\n")

		dashboard.section.buttons.type = "text"
		dashboard.section.buttons.val = data.buttons
		dashboard.section.buttons.opts = {
			position = "center",
			hl = "Keyword",
		}

		dashboard.section.footer.val = data.footer_val("...")

		-- ヘッダー → フッター (セリフ・起動時間) → ボタン (クイック操作) の順に並び替え
		dashboard.config.layout = {
			{ type = "padding", val = 1 },
			dashboard.section.header,
			{ type = "padding", val = 1 },
			dashboard.section.footer,
			{ type = "padding", val = 1 },
			dashboard.section.buttons,
		}

		alpha.setup(dashboard.config)

		-- ダッシュボードだけ不透明にするため、kanagawaの背景色を明示した専用ハイライトを定義する
		local colors = require("kanagawa.colors").setup()
		vim.api.nvim_set_hl(0, "AlphaOpaque", { fg = colors.theme.ui.fg, bg = colors.theme.ui.bg })

		-- ボタンを1行にまとめたため、ショートカットキーはバッファローカルで手動定義する
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "alpha",
			callback = function(ev)
				vim.keymap.set("n", "f", "<cmd>Telescope find_files<cr>", { buffer = ev.buf, silent = true })
				vim.keymap.set("n", "o", function()
					require("oil").open_float(nil, { preview = {} })
				end, { buffer = ev.buf, silent = true })
				vim.keymap.set("n", "q", "<cmd>qa<cr>", { buffer = ev.buf, silent = true })

				-- 同じウィンドウで開く別のファイルに設定が残らないよう、alphaの表示中だけ不透明な背景を割り当てる
				local function set_opaque(enable)
					vim.wo.winhighlight = enable and "Normal:AlphaOpaque,NormalNC:AlphaOpaque" or ""
				end
				set_opaque(true)
				vim.api.nvim_create_autocmd("BufEnter", {
					buffer = ev.buf,
					callback = function()
						set_opaque(true)
					end,
				})
				vim.api.nvim_create_autocmd("BufLeave", {
					buffer = ev.buf,
					callback = function()
						set_opaque(false)
					end,
				})
			end,
		})

		-- 起動完了後 (VeryLazy) に正確な起動時間で footer を再計算し、再描画する
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				local stats = require("lazy").stats()
				local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
				dashboard.section.footer.val = data.footer_val(ms)
				pcall(vim.cmd.AlphaRedraw)
			end,
		})
	end,
}
