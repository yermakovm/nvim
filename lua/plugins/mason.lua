-- external tooling installer
-- don't forget to add  C:\Users\$USERNAME\AppData\Local\nvim-data\mason\bin to PATH

return {
	"mason-org/mason.nvim",
	config = function()
		require("mason").setup {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
			ensure_installed = { "lua_ls", "netcoredbg", "vstls", "vue-language-server" },
		}
	end,
}
