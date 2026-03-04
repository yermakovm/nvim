-- Declare a global function to retrieve the current directory

return {
  'stevearc/oil.nvim',
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
    default_file_explorer = true,
    skip_confirm_for_simple_edits = true,
    view_options = {
      show_hidden = true,
    },

    float = {
      preview_split = "right",
      border = 'single',
      max_width = 0.8,
      max_height = 0.8,
    },

    keymaps = {
      ["g?"] = { "actions.show_help", mode = "n" },
      ["<C-p>"] = "actions.preview",
      ["<C-c>"] = { "actions.close", mode = "n" },
      ["-"] = { "actions.parent", mode = "n" },
      ["_"] = { "actions.open_cwd", mode = "n" },
      ["gs"] = { "actions.change_sort", mode = "n" },
      ["gx"] = "actions.open_external",
      ["g."] = { "actions.toggle_hidden", mode = "n" },

      ["l"] = { "actions.select", mode = "n" },
      ["h"] = { "actions.parent", mode = "n" },

      ["<Right>"] = { "actions.select", mode = "n" },
      ["<Left>"] = { "actions.parent", mode = "n" },
      ["q"] = { "actions.close", mode = "n" },
    }
  },
  keys = {
    {
      "<leader>e",
      mode = { "n", "v" },
      function() require("oil").open_float(nil, { preview = {} }) end,
    },
  },

  dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  lazy = false,
}
