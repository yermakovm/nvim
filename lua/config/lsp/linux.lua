	return function(env)
		if not env.has("ccls") then
			return {
				servers = {},
			}
		end
	
		return {
			servers = {
				ccls = {
					server_name = "ccls",
					server = {
						name = "nvim_lsp",
						config = {
							init_options = {
								compilationDatabaseDirectory = ".",
								index = {
									threads = 0,
								},
								clang = {
									excludeArgs = { "-frounding-math" },
								},
							},
						},
					},
				},
			},
		}
	end
