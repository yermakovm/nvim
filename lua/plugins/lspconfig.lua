-- New nvim 0.12 format LSP configuration
return {
	"neovim/nvim-lspconfig",
	config = function()
		local profile = require("config.profile")
		
		-- Map server names to their config handlers
		local server_configs = {}
		
		for server_name, server_data in pairs(profile.lsp.servers) do
			-- Get server config (extracted from server_data)
			local server_config = server_data.config or {}
			
			-- Store server name -> config mapping
			server_configs[server_name] = server_config
			
			-- Skip if explicitly disabled
			if server.enabled ~= true and server.enabled ~= false then
				-- Check if server is enabled by default
				if server.enabled == false then
					-- Explicitly disabled, skip
					server_configs[server_name] = nil
				end
			end
		end
		
		-- Remove nil entries (disabled servers)
		local active_servers = {}
		for server_name, config in pairs(server_configs) do
			if config ~= nil then
				active_servers[server_name] = config
			end
		end
		
		-- Sort servers alphabetically
		table.sort(active_servers)
		
		-- Start each LSP client
		for server_name, server_config in pairs(active_servers) do
			vim.lsp.start_client({
				name = server_name,
				server_config = server_config,
			})
		end
		
		-- Enable all LSP clients
		vim.lsp.enable()
		
		-- Set up LSP handlers if needed
		if server_configs.lua_ls then
			vim.lsp.set_handlers({
				server_name = "lua_ls",
				-- Add any custom handlers here
			})
		end
		
		-- Cleanup on quit
		local function cleanup()
			for _, server in ipairs(vim.lsp.get_clients({ "buffer" })) do
				vim.lsp.stop_client(server)
			end
		end
		
		vim.api.nvim_create_autocmd("VimLeave", {
			callback = cleanup,
			desc = "Stop LSP clients on quit",
		})
	end,
}
