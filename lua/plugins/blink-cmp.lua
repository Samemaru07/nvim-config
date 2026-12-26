local web_react_filetypes = require("core.filetypes").web.react
local blocked_auto_bracket_filetypes = vim.list_extend(vim.deepcopy(web_react_filetypes), {
	"vue",
	"tex",
	"plaintex",
})

return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = { "rafamadriz/friendly-snippets", "moyiz/blink-emoji.nvim", "L3MON4D3/LuaSnip" },
	event = "InsertEnter",
	opts = {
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
						blocked_filetypes = vim.deepcopy(blocked_auto_bracket_filetypes),
					},
					semantic_token_resolution = {
						blocked_filetypes = vim.deepcopy(blocked_auto_bracket_filetypes),
					},
				},
			},
		},
		sources = {
			-- bufferは日本語を含む無関係な候補が出るため使わず、LSPなどの補完のみにする
			default = { "lsp", "path", "snippets", "emoji" },
			-- texlabが出さないsiunitx等のパッケージコマンドを、vimtexのomni補完から補う
			per_filetype = {
				tex = { inherit_defaults = true, "omni" },
			},
			providers = {
				lsp = {
					transform_items = function(_, items)
						if not vim.tbl_contains({ "tex", "plaintex" }, vim.bo.filetype) then
							return items
						end
						return vim.tbl_filter(function(item)
							return not (
								item.kind == vim.lsp.protocol.CompletionItemKind.Function
								and item.detail == "user-defined"
							)
						end, items)
					end,
				},
				omni = {
					transform_items = function(_, items)
						-- texlabの候補と重複するため、omniの候補はsiunitxのコマンドだけに絞る
						return vim.tbl_filter(function(item)
							local detail = item.labelDetails and item.labelDetails.detail or ""
							return detail:find("siunitx", 1, true) ~= nil
						end, items)
					end,
				},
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
