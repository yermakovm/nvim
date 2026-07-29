return 
-- Define the server configuration
vim.lsp.config('jsonls', {
  cmd = { vim.fn.stdpath("data") .. "/mason/bin/vscode-json-language-server", "--embedded-ids" },
  filetypes = { "json", "jsonc" },
  root_markers = { "package.json", ".git" },
  settings = {
    json = {
      validate = { enable = true },
    },
  },
})
