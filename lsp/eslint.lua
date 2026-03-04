local vue_language_server_path = vim.fn.stdpath('data') ..
	"/mason/packages/eslint-lsp/node_modules/vscode-langservers-extracted"

local eslint_config = {
	location = vue_language_server_path,
}

vim.lsp.config('eslint', eslint_config)
