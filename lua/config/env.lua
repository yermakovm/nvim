local uname = vim.uv.os_uname()

local function sanitize_module_name(name)
	if not name or name == "" then
		return nil
	end

	return name:lower():gsub("[^%w]+", "_"):gsub("^_+", ""):gsub("_+$", "")
end

local M = {
	sysname = uname.sysname,
	profile_name = sanitize_module_name(vim.env.NVIM_PROFILE),
	is_linux = uname.sysname == "Linux",
	is_macos = uname.sysname == "Darwin",
	is_windows = uname.sysname == "Windows_NT",
}

function M.has(bin)
	return vim.fn.executable(bin) == 1
end

return M
