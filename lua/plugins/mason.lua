-- external tooling installer
-- don't forget to add  C:\Users\$USERNAME\AppData\Local\nvim-data\mason\bin to PATH

return {
	"mason-org/mason.nvim",
	lazy = false,
	config = function()
		local profile = require("config.profile")

		require("mason").setup {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
		}

		local registry = require("mason-registry")
		registry.refresh(function(ok, errors)
			if not ok then
				vim.notify(table.concat(errors or {}, "\n"), vim.log.levels.ERROR, { title = "Mason registry" })
				return
			end

			for package_name, enabled in pairs(profile.mason) do
				if enabled then
					local found, package = pcall(registry.get_package, package_name)
					if not found then
						vim.notify(package, vim.log.levels.ERROR, { title = "Unknown Mason package" })
					elseif not package:is_installed() then
						package:install()
					end
				end
			end
		end)
	end,
}
