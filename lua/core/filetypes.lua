local web = {
	markup = { "html", "css" },
	scripts = { "javascript", "typescript" },
	react = { "javascriptreact", "typescriptreact" },
}

web.all = {}
for _, group in ipairs({ web.markup, web.scripts, web.react }) do
	vim.list_extend(web.all, group)
end

return {
	web = web,
}
