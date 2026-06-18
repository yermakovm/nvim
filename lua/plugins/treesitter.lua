return {
  "nvim-treesitter/nvim-treesitter",
  branch = 'main',
  enabled = false,
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      highlight = {
        enable = true, -- Enable Tree-sitter powered syntax highlighting
      },
      indent = {
        enable = true,  -- Enable Tree-sitter powered indentation
      },
      ensure_installed = { -- List of parsers to always install
        "c_sharp",
        "lua",
        "javascript",
        "typescript",
        "html",
        "css",
        "scss",
        "vue",
        "json",
        "powershell",
        -- Add more languages as needed
      },
      auto_install = true, -- Automatically install missing parsers
    })
  end,
}
