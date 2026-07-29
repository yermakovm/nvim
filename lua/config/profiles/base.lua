return {
	features = {
		dotnet = false,
	},
	lint = {},
	lsp = {
		clangd = true,
		cssls = true,
		eslint = true,
		html = true,
		lua_ls = true,
		vtsls = true,
		vue_ls = true,
    jsonls = true,
	},
	mason = {
		clangd = true,
		["css-lsp"] = true,
		["eslint-lsp"] = true,
		["html-lsp"] = true,
		["lua-language-server"] = true,
		vtsls = true,
		["vue-language-server"] = true,
		["json-lsp"] = true,
	},
}
