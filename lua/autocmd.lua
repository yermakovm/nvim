local profile = require("config.profile")
local env = require "config.env"

-- Kitty margin management
if profile.ui.kitty_padding then
  vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
      vim.defer_fn(function()
        vim.cmd("silent !kitty @ set-spacing padding=0")
      end, 100)
    end,
  })

  vim.api.nvim_create_autocmd("VimLeave", {
    callback = function()
      vim.cmd("silent !kitty @ set-spacing padding=21.75")
    end,
  })
end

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
