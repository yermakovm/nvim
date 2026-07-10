return function(env)
	if not env.has("clang-tidy") then
		return {}
	end

	return {
		lint = {
			linters_by_ft = {
				c = { "clangtidy" },
				cpp = { "clangtidy" },
			},
		},
	}
end
