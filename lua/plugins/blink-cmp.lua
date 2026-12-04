return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = { "rafamadriz/friendly-snippets", "moyiz/blink-emoji.nvim", "L3MON4D3/LuaSnip" },
	event = "InsertEnter",
	opts = {
		enabled = function()
			return not vim.b.skkeleton_active
		end,
		keymap = {
			preset = "enter",
			["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
			["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
		},
		appearance = {
			nerd_font_variant = "mono",
		},
		completion = {
			documentation = { auto_show = true },
			list = {
				selection = {
					preselect = false,
				},
			},
			accept = {
				auto_brackets = {
					-- texlabは全コマンドをFunction種別で返し、引数なしコマンドにも括弧が付くため、tex系を対象外にする
					kind_resolution = {
						blocked_filetypes = { "typescriptreact", "javascriptreact", "vue", "tex", "plaintex" },
					},
					semantic_token_resolution = {
						blocked_filetypes = { "typescriptreact", "javascriptreact", "vue", "tex", "plaintex" },
					},
				},
			},
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer", "emoji" },
			providers = {
				path = {
					enabled = function()
						return not vim.tbl_contains({ "markdown", "tex", "plaintex" }, vim.bo.filetype)
					end,
				},
				emoji = {
					module = "blink-emoji",
					name = "Emoji",
					score_offset = 15,
					opts = { insert = true },
				},
			},
		},
		fuzzy = { implementation = "prefer_rust_with_warning" },
		snippets = { preset = "luasnip" },
	},
	opts_extend = { "sources.default" },
}
