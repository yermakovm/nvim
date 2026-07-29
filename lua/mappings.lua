-- custom mappings
local map = vim.keymap.set
local n_opts = { silent = true, noremap = true }
local t_opts = { silent = true }

map('n', '<C-h>', '<C-w>h', n_opts)
map('n', '<C-j>', '<C-w>j', n_opts)
map('n', '<C-k>', '<C-w>k', n_opts)
map('n', '<C-l>', '<C-w>l', n_opts)

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map("i", "<C-v>", "<Esc>\"+pa", n_opts)
map("t", "<C-v>", "<Esc>\"+pa", n_opts)


map("", "<leader>f", function()
	vim.lsp.buf.format({ async = true, timeout_ms = 500 })
end, { desc = "Format file" })
map("n", ";", ":", { desc = "CMD enter command mode" })

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<]t>", vim.cmd.tabnext)
vim.keymap.set("n", "<[t>", vim.cmd.tabprevious)

map('n', '<leader>q', '<cmd>bdel<CR>', { desc = "Close current buffer" })

vim.keymap.set('n', '[x', function() vim.diagnostic.goto_prev() end, opts)
vim.keymap.set('n', ']x', function() vim.diagnostic.goto_next() end, opts)

vim.keymap.set('n', '<leader>ih', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle Inlay Hints' })
