return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>sf", function() require("fzf-lua").files() end,     desc = "[S]earch [F]iles",   mode = "n" },
    { "<leader>sg", function() require("fzf-lua").live_grep() end, desc = "[S]earch [G]rep",    mode = "n" },
    { "<leader>sb", function() require("fzf-lua").buffers() end,   desc = "[S]earch [B]uffers", mode = "n" },
    {
      "<leader>/",
      function()
        require("fzf-lua").lgrep_curbuf({
          winopts = {
            height = 0.5,
            width = 0.5,
          }
        })
      end,
      desc = "[G]rep in buffer",
      mode = "n"
    },
    { "<leader>r",   function() require("fzf-lua").resume() end,                                                          desc = "[S]earch [R]esume",           mode = "n" },
    {
      "<leader>sr",
      function()
        require("fzf-lua").lsp_references({
          winopts = {
            height = 0.3,
            width = 0.3,
            relative = "cursor",
          }
        })
      end,
      desc = "[L]ist [R]eferences",
      mode = "n"
    },
    { "<leader>si",  function() require("fzf-lua").lsp_implementations() end,                                             desc = "[L]ist [I]mplementations",    mode = "n" },
    { "<leader>sd",  function() require("fzf-lua").lsp_definitions() end,                                                 desc = "[L]ist [D]efinitions",        mode = "n" },
    { "<leader>st",  function() require("fzf-lua").lsp_typedefs() end,                                                    desc = "[L]ist [T]ype [D]efinitions", mode = "n" },
    { "<leader>gd",  function() require("fzf-lua").git_diff() end,                                                        desc = "[G]it [D]iff",                mode = "n" },
    { "<leader>gs",  function() require("fzf-lua").git_status() end,                                                      desc = "[G]it [S]tatus",              mode = "n" },
    { "<leader>gc",  function() require("fzf-lua").git_commits() end,                                                     desc = "[G]it [C]ommits",             mode = "n" },
    { "<leader>glc", function() require("fzf-lua").git_bcommits() end,                                                    desc = "[G]it [B]uffer commits",      mode = "n" },
    { "<leader>gb",  function() require("fzf-lua").git_branches({ winopts = { split = "belowright new" } }) end,          desc = "[G]it [B]ranches",            mode = "n" },
    { "<leader>x",   function() require("fzf-lua").diagnostics_document({ winopts = { split = "belowright new" } }) end,  desc = "[X] Diagnostics local",       mode = "n" },
    { "<leader>X",   function() require("fzf-lua").diagnostics_workspace({ winopts = { split = "belowright new" } }) end, desc = "[X] Diagnostics global",      mode = "n" },
    { "<leader>k",   function() vim.lsp.buf.hover() end,                                                                  mode = "n" },
    {
      "<leader>ca",
      function()
        require("fzf-lua").lsp_code_actions({
          winopts = {
            height = 0.4,
            width = 0.7,
            relative = "cursor",
          }
        })
      end,
      mode = "n"
    },
    { "<leader>sv", function() require("fzf-lua").grep_visual() end, desc = "[S]earch [V]isual", mode = "v" },
  },
  opts = {
    winopts = {
      width = 0.8,
      height = 0.8,
    },
    keymap = {
      fzf = {
        ["ctrl-q"] = "select-all+accept",
      },
    },
    git_diff = {
      cmd       = "git --no-pager diff --color=always",
      previewer = "bat",
    },
    git = {
      diff = {
        cmd = "git --no-pager diff --color=always --name-only {ref}",
        preview = "git diff --color=always {ref} {file}",
      }
    },
  },
}
