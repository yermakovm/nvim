return {
  'neovim/nvim-lspconfig',
  config = function()
    vim.lsp.enable('lua_ls')
    vim.lsp.enable('eslint')
    vim.lsp.enable('powershell')

    -- powered by easy-dotnet
    --vim.lsp.enable('roslyn')

    vim.lsp.enable({ 'vtsls', 'vue_ls' })
    vim.lsp.enable('cssls')
    vim.lsp.enable('css_variables')
    vim.lsp.enable('html')

    -- if you need NES
    --vim.lsp.enable('copilot')
  end
}
