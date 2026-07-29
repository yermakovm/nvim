return function(env)
	return {
		features = {},
		lint = env.has("clang-tidy") and {
			c = { "clangtidy" },
			cpp = { "clangtidy" },
		} or {},
	}
end
