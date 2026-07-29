return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main", -- Crucial for 0.12 compatibility
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local treesitter = require("nvim-treesitter")
    treesitter.install({ "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "vue", "javascript", "typescript", "tsx", "css", "html", "c", "cpp", "json", "yaml", "bash", "dockerfile", "gitignore" })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
