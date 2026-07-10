-- external tooling installer
-- don't forget to add  C:\Users\$USERNAME\AppData\Local\nvim-data\mason\bin to PATH

return {
	"mason-org/mason.nvim",
	config = function()
		local profile = require("config.profile")

		require("mason").setup {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
			ensure_installed = profile.mason.ensure_installed,
		}

		vim.api.nvim_create_autocmd("User", {
			pattern = "MasonDone",
			callback = function()
				local ensure = profile.mason.ensure_installed
				local registry = require("mason-registry")
				for _, pkg_name in ipairs(ensure) do
					local ok, pkg = pcall(registry.get_package, registry, pkg_name)
					if ok and not pkg:is_installed() then
						pkg:install()
					end
				end
			end,
		})
	end,
}
