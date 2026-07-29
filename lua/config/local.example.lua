return {
	-- Copy this file to lua/config/local.lua for untracked machine-specific tweaks.
	features = {
		dotnet = true,
	},
	mason = {
		netcoredbg = true,
	},
	lsp = {
		clangd = false,
	},
}
