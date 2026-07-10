return {
  'sindrets/diffview.nvim',
  keys = {
    { "<leader>gd", "<cmd>DiffViewOpen -- %<cr>",     desc = "[G]it [D]iff",    mode = "n" },
    { "<leader>gh", "<cmd>DiffViewFileHistory %<cr>", desc = "[G]it [H]istory", mode = "n" },
    { "<leader>go", "<cmd>DiffviewOpen<cr>",          desc = "[G]it [O]pen" },
    { "<leader>gc", "<cmd>DiffviewClose<cr>",         desc = "[G]it [C]lose" },
  }
}
