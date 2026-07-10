local function has_server(env, command, package)
	return env.has(command) or env.has_mason_package(package)
end

return function(env)
	local has_lua_ls = env.has("lua-language-server")
		or env.has_mason_package("lua-language-server")
		or env.has_mason_package("lua_ls")
	local has_node = env.has("node")
	local vue_language_server_path = env.data_path(
		"mason",
		"packages",
		"vue-language-server",
		"node_modules",
		"@vue",
		"language-server"
	)
	local eslint_language_server_path = env.data_path(
		"mason",
		"packages",
		"eslint-lsp",
		"node_modules",
		"vscode-langservers-extracted"
	)
	local css_language_server_path = env.data_path(
		"mason",
		"packages",
		"css-lsp",
		"node_modules",
		"vscode-langservers-extracted"
	)
	local css_variables_server_path = env.data_path(
		"mason",
		"packages",
		"css-variables-language-server",
		"node_modules",
		"vscode-langservers-extracted"
	)
	local html_language_server_path = env.data_path(
		"mason",
		"packages",
		"html-lsp",
		"node_modules",
		"vscode-langservers-extracted"
	)
	local tsserver_filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" }
	local vue_plugin = {
		name = "@vue/typescript-plugin",
		location = vue_language_server_path,
		languages = { "vue" },
		configNamespace = "typescript",
	}
	
	local function get_server_path(env, package_name)
		return env.data_path("mason", "packages", package_name, "node_modules", "vscode-langservers-extracted")
	end

	local servers = {
		ccls = {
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
				filetypes = { "cpp", "c" },
			},
		},
		lua_ls = {
			server_name = "lua_ls",
			server = {
				name = "nvim_lsp",
				config = {
					settings = {
						"lua.terraform.format.enable",
						"lua.terraform.format.indent_size",
						"lua.terraform.format.prettier_enabled",
						"lua.terraform.format.roundtrip_enabled",
					},
				},
			},
		},
		vtsls = {
			server_name = "vtsls",
			server = {
				name = "nvim_lsp",
				config = {
					settings = {
						vtsls = {
							tsserver = {
								globalPlugins = {
									vue_plugin,
								},
							},
						},
					},
					filetypes = tsserver_filetypes,
				},
			},
		},
		eslint = {
			server_name = "eslint",
			server = {
				name = "nvim_lsp",
				config = {
					location = eslint_language_server_path,
				},
			},
		},
		vue_ls = {
			server_name = "vue_ls",
			server = {
				name = "nvim_lsp",
				config = {
					location = vue_language_server_path,
				},
			},
		},
		cssls = {
			server_name = "cssls",
			server = {
				name = "nvim_lsp",
				config = {
					location = css_language_server_path,
				},
			},
		},
		css_variables = {
			server_name = "css_variables",
			server = {
				name = "nvim_lsp",
				config = {
					location = css_variables_server_path,
				},
			},
		},
		html = {
			server_name = "html",
			server = {
				name = "nvim_lsp",
				config = {
					location = html_language_server_path,
				},
			},
		},
	}

	-- Convert to numeric table (sorted by server_name)
	local result = {}
	local i = 1
	for _, server in ipairs(servers) do
		result[i] = {
			server_name = server.server_name,
			server = server.server or {},
		}
		i = i + 1
	end

	-- Sort servers by server_name
	table.sort(servers, function(a, b)
		return a.server_name < b.server_name
	end)

	-- Convert to numeric table
	local result = {}
	local i = 1
	for _, server in ipairs(servers) do
		result[i] = {
			server_name = server.server_name,
			server = server.server or {},
		}
		i = i + 1
	end

	return {
	mason = {
		ensure_installed = { 
			"lua_ls", 
			"vtsls", 
			"vue-language-server", 
			"eslint-lsp",
			"css-lsp", 
			"css-variables-language-server", 
			"html-lsp",
			"ccls"
		},
	},
	filetypes = {
		ccls = { "cpp", "c" },
	},
	servers = result,
}
end
