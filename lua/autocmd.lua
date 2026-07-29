local profile = require("config.profile")
local env = require("config.env")

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    if #vim.api.nvim_list_uis() == 0 then
      return
    end

    vim.notify("Config loaded for " .. env.sysname, vim.log.levels.INFO, {
      title = "Neovim",
    })
  end,
})
