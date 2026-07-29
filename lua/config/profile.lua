local env = require("config.env")

local function merge(dst, src)
	for key, value in pairs(src or {}) do
		if type(value) == "table"
			and type(dst[key]) == "table"
			and not vim.islist(value)
			and not vim.islist(dst[key])
		then
			merge(dst[key], value)
		else
			dst[key] = vim.deepcopy(value)
		end
	end
end

local function load(module_name, optional)
	if optional and not package.searchpath(module_name, package.path) then
		return nil
	end

	local overlay = require(module_name)
	if type(overlay) == "function" then
		overlay = overlay(env)
	end

	if type(overlay) ~= "table" then
		error(module_name .. " must return a table or function returning a table")
	end

	return overlay
end

local os_profile
if env.is_linux then
	os_profile = "linux"
elseif env.is_macos then
	os_profile = "macos"
elseif env.is_windows then
	os_profile = "windows"
else
	error("unsupported operating system: " .. env.sysname)
end

local profile = vim.deepcopy(load("config.profiles.base"))
merge(profile, load("config.profiles." .. os_profile))

if env.profile_name then
	merge(profile, load("config.profiles.named." .. env.profile_name))
end

local local_profile = load("config.local", true)
if local_profile then
	merge(profile, local_profile)
end

return profile
