-- :find via `rg --files` + matchfuzzy(). The old 'path' = "**" walked vendor/
-- and node_modules/ on every :find completion (~2 s here) and every gf miss.
function _G.RgFindFiles(arg, _)
	local files = vim.fn.systemlist({ "rg", "--files", "--hidden", "--glob", "!.git" })
	return arg == "" and files or vim.fn.matchfuzzy(files, arg)
end

vim.o.findfunc = "v:lua.RgFindFiles"
