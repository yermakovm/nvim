return {
  'neovim/nvim-lspconfig',
  config = function()
    vim.lsp.enable('lua_ls')
    vim.lsp.config("ccls", {
      init_options = {
        compilationDatabaseDirectory = ".",
        index = {
          threads = 0,
        },
        clang = {
          excludeArgs = { "-frounding-math" },
        },
      }
    })
    vim.lsp.enable('ccls')
  end
}
