local profile = require("config.profile")

return {
  "GustavEikaas/easy-dotnet.nvim",
  enabled = profile.env.is_windows,
  dependencies = { "nvim-lua/plenary.nvim", },
  config = function()
    require("easy-dotnet").setup({
    })
  end
}
