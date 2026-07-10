return {
	-- Windows-specific settings would go here
	-- No additional LSP servers by default on Windows
	shell = {
		shell = "powershell.exe",
		shellxquote = "",
		shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command ",
		shellquote = "",
		shellpipe = "| Out-File -Encoding UTF8 %s",
		shellredir = "| Out-File -Encoding UTF8 %s",
		shellslash = false,
	},
}
