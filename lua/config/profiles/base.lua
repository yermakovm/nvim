local function merge_tables(dst, src)
	for key, value in pairs(src or {}) do
		if type(value) == "table" and type(dst[key]) == "table" then
			merge_tables(dst[key], value)
		else
			dst[key] = vim.deepcopy(value)
		end
	end
end

local function extend_unique(dst, items)
	local seen = {}

	for _, item in ipairs(dst) do
		seen[item] = true
	end

	for _, item in ipairs(items or {}) do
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

return function(env)
	local function apply_module(profile, module)
		if module.mason and module.mason.ensure_installed then
			extend_unique(profile.mason.ensure_installed, module.mason.ensure_installed)
			module.mason.ensure_installed = nil
		end

		if module.lint and module.lint.linters_by_ft then
			merge_linters_by_ft(profile.lint.linters_by_ft, module.lint.linters_by_ft)
			module.lint.linters_by_ft = nil
		end

		if module.filetypes then
			for server_name, ft_table in pairs(module.filetypes) do
				if type(ft_table) == "boolean" then
					if profile.filetypes[server_name] == nil then
						profile.filetypes[server_name] = true
					end
				else
					extend_unique(profile.filetypes[server_name], ft_table)
				end
			end
			module.filetypes = nil
		end

		merge_tables(profile, module)
	end
	local profile = {
		mason = {
			ensure_installed = {},
		},
		lint = {
			linters_by_ft = {},
		},
		filetypes = {},
		lsp = {
			servers = {},
		},
	}

	for _, module_name in ipairs({
		"config.lint.base",
		"config.lsp.base",
	}) do
		local server_table = require(module_name)(env)
		if server_table and server_table.servers then
			for _, server in pairs(server_table.servers) do
				if type(server) == "table" and server.server_name then
					table.insert(profile.lsp.servers, server)
				elseif type(server) == "table" and server.enabled ~= false then
					table.insert(profile.lsp.servers, server)
				end
			end
		end
	end

	if env.is_linux then
		apply_module(profile, require("config.lint.linux")(env))
		apply_module(profile, require("config.lsp.linux")(env))
	elseif env.is_macos then
		apply_module(profile, require("config.lint.macos")(env))
		apply_module(profile, require("config.lsp.macos")(env))
	elseif env.is_windows then
		apply_module(profile, require("config.lint.windows")(env))
		apply_module(profile, require("config.lsp.windows")(env))
	end

	return profile
end
