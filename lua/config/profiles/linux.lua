	return function(env)
		if env.has("ccls") then
			return {
				filetypes = {
					ccls = true,
				},
			}
		end
	
		return {
			ui = {
				kitty_padding = env.has("kitty"),
			},
		}
	end
