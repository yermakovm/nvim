local env = require("config.env")

local function merge_tables(dst, src)
	for key, value in pairs(src or {}) do
		if type(value) == "table" and type(dst[key]) == "table" then
			merge_tables(dst[key], value)
		else
			dst[key] = vim.deepcopy(value)
		end
	end
end

local function merge_servers(dst, src)
	for server_name, server_data in pairs(src or {}) do
		if type(server_data) == "table" and server_data.server_name then
			local new_server = {
				server_name = server_data.server_name,
				server = server_data.server or {},
			}
			table.insert(dst, new_server)
		elseif type(server_data) == "table" then
			table.insert(dst, server_data)
		end
	end
end

local function extend_unique(dst, items)
	if not items then
		return
	end
	if not dst then
		return
	end
	
	local seen = {}
	
	for _, item in ipairs(dst) do
		seen[item] = true
	end
	
	for _, item in ipairs(items) do
		if not seen[item] then
			table.insert(dst, item)
			seen[item] = true
		end
	end
end

local function merge_linters_by_ft(dst, src)
	for ft, linters in pairs(src or {}) do
		dst[ft] = dst[ft] or {}
		extend_unique(dst[ft], linters)
	end
end

local profile = {
	env = env,
	mason = {
		ensure_installed = {},
	},
	lint = {
		linters_by_ft = {},
	},
	lsp = {
		servers = {},
	},
	filetypes = {},
	ui = {
		kitty_padding = false,
	},
}

local function apply_overlay(overlay)
	if type(overlay) == "function" then
		overlay = overlay(env)
	end

	if not overlay then
		return
	end

	overlay = vim.deepcopy(overlay)

	if overlay.mason and overlay.mason.ensure_installed then
		extend_unique(profile.mason.ensure_installed, overlay.mason.ensure_installed)
		overlay.mason.ensure_installed = nil
	end

	if overlay.lint and overlay.lint.linters_by_ft then
		merge_linters_by_ft(profile.lint.linters_by_ft, overlay.lint.linters_by_ft)
		overlay.lint.linters_by_ft = nil
	end
	
	if overlay.lsp and overlay.lsp.servers then
		merge_servers(profile.lsp.servers, overlay.lsp.servers)
		overlay.lsp.servers = nil
	end
	
	if overlay.servers then
		merge_tables(profile.lsp.servers, overlay.servers)
		overlay.servers = nil
	end
	
	if overlay.filetypes then
		if type(profile.filetypes) == "table" then
			for server_name, ft_table in pairs(overlay.filetypes) do
				if type(ft_table) == "boolean" then
					if profile.filetypes[server_name] == nil then
						profile.filetypes[server_name] = true
					end
				else
					extend_unique(profile.filetypes[server_name], ft_table)
				end
			end
		end
		overlay.filetypes = nil
	end

	merge_tables(profile, overlay)
end

local overlays = { "config.profiles.base" }

if env.is_linux then
	table.insert(overlays, "config.profiles.linux")
elseif env.is_macos then
	table.insert(overlays, "config.profiles.macos")
elseif env.is_windows then
	table.insert(overlays, "config.profiles.windows")
end

if env.profile_name then
	table.insert(overlays, "config.profiles.named." .. env.profile_name)
end

if env.hostname_module then
	table.insert(overlays, "config.profiles.machines." .. env.hostname_module)
end

table.insert(overlays, "config.local")

for _, module_name in ipairs(overlays) do
	local ok, overlay = pcall(require, module_name)

	if ok then
		apply_overlay(overlay)
	end
end

return profile
