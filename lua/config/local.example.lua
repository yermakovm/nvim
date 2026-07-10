return {
	-- Copy this file to lua/config/local.lua for untracked machine-specific tweaks.
	mason = {
		ensure_installed = {
			"netcoredbg",
		},
	},
	lsp = {
		servers = {
			{
				server_name = "ccls",
				server = {
					name = "nvim_lsp",
					config = {
						init_options = {
							compilationDatabaseDirectory = ".",
							index = { threads = 0 },
							clang = { excludeArgs = { "-frounding-math" } },
						},
					},
				},
			},
		},
	},
}
