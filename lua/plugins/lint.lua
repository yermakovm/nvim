return {
	"mfussenegger/nvim-lint",
	lazy = false,
	enabled = function()
		return next(require("config.profile").lint) ~= nil
	end,
	config = function()
		local profile = require("config.profile")
		local lint = require("lint")
		local linters_by_ft = profile.lint

		lint.linters_by_ft = linters_by_ft

		if next(linters_by_ft) == nil then
			return
		end

		local lint_group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_group,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
