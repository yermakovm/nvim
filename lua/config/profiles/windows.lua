return function(env)
	local shell = env.has("pwsh") and "pwsh" or (env.has("powershell.exe") and "powershell.exe" or nil)
	local profile = {
		features = { dotnet = env.has("dotnet") },
		mason = { netcoredbg = env.has("dotnet") },
	}

	if shell then
		profile.shell = {
			shell = shell,
			shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command ",
			shellpipe = "| Out-File -Encoding UTF8 %s",
			shellquote = "",
			shellredir = "| Out-File -Encoding UTF8 %s",
			shellslash = false,
			shellxquote = "",
		}
	end

	return profile
end
