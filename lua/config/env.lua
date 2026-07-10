local uv = vim.uv or vim.loop
local uname = uv.os_uname()

local function join_path(root, ...)
	local path = root

	for _, part in ipairs({ ... }) do
		path = path .. "/" .. part
	end

	return path
end

local function sanitize_module_name(name)
	if not name or name == "" then
		return nil
	end

	return name:lower():gsub("[^%w]+", "_"):gsub("^_+", ""):gsub("_+$", "")
end

local data_path = vim.fn.stdpath("data")
local config_path = vim.fn.stdpath("config")
local profile_name = sanitize_module_name(vim.env.NVIM_PROFILE)

local M = {
	sysname = uname.sysname,
	hostname = uname.nodename,
	hostname_module = sanitize_module_name(uname.nodename),
	profile_name = profile_name,
	is_linux = uname.sysname == "Linux",
	is_macos = uname.sysname == "Darwin",
	is_windows = uname.sysname == "Windows_NT",
}

function M.has(bin)
	return vim.fn.executable(bin) == 1
end

function M.has_any(bins)
	for _, bin in ipairs(bins) do
		if M.has(bin) then
			return true
		end
	end

	return false
end

function M.data_path(...)
	return join_path(data_path, ...)
end

function M.config_path(...)
	return join_path(config_path, ...)
end

function M.has_mason_package(package)
	return uv.fs_stat(M.data_path("mason", "packages", package)) ~= nil
end

return M
