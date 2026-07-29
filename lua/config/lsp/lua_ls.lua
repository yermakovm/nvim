return {
  cmd = { "lua-language-server" },
  filetypes = { "lua", "luac", "luau" },
  root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
  settings = {
    Lua = {
      hint = {
        enable = true,      -- Main toggle to turn on hints
        arrayIndex = "All", -- "All", "None", or "Disable"
        await = true,
        paramName = "All",  -- "All", "Literal", or "Disable"
        paramType = true,
        setType = true,
      },
    },
  },

}
