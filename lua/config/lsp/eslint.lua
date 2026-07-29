return {
  cmd = { "vscode-eslint-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "json", "jsonc" },
  root_markers = { "package.json", ".eslintrc", ".eslintrc.js", ".eslintrc.json", ".git" },
}
