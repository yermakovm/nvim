vim.g.mapleader = " "
vim.o.termguicolors = true
vim.o.laststatus = 3
for _, plugin in ipairs({
	"gzip",
	"matchit",
	"matchparen",
	"netrwPlugin",
	"tarPlugin",
	"tohtml",
	"tutor",
	"zipPlugin",
}) do
	vim.g["loaded_" .. plugin] = 1
end

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	local repo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "config.lazy"
-- load plugins
require("lazy").setup({
	spec = {
		{ import = "plugins" },
		{ import = "plugins.ui" },
		{ import = "plugins.colorschemes" },
		{ import = "plugins.debug" },
		{ import = "plugins.git" },
		{ import = "plugins.ai" },
	}
}, lazy_config)

require "vim_options"

require("autocmd")
vim.schedule(function()
	require "mappings"
end)

local servers = {}
for name, enabled in pairs(require("config.profile").lsp) do
	if enabled then
		table.insert(servers, name)
	end
end
table.sort(servers)
vim.lsp.enable(servers)
