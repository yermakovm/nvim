vim.lsp.set_log_level("error")
vim.opt.number = true
vim.opt.relativenumber = false
vim.loader.enable()
vim.o.ignorecase = true
vim.o.updatetime = 250
vim.o.laststatus = 3;
vim.o.winborder = 'single'
vim.opt.cursorline = true

vim.g.ai_cmp = false
vim.diagnostic.config({ virtual_text = true })

-- neovide
vim.g.neovide_cursor_animation_length = 0
vim.g.neovide_scroll_animation_length = 0
vim.g.neovide_opacity = 1
vim.g.neovide_normal_opacity = 1
vim.g.neovide_window_blurred = false

vim.o.clipboard = 'unnamedplus'

vim.o.cmdheight = 0
vim.o.scrolloff = 10

if vim.loop.os_uname().sysname ~= "Linux" then
  vim.o.shell = 'powershell.exe'
  vim.o.shellxquote = ''
  vim.o.shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command '
  vim.o.shellquote = ''
  vim.o.shellpipe = '| Out-File -Encoding UTF8 %s'
  vim.o.shellredir = '| Out-File -Encoding UTF8 %s'
  vim.opt.shellslash = false
end

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "", -- Icon for Error
      [vim.diagnostic.severity.WARN] = "", -- Icon for Warning
      [vim.diagnostic.severity.INFO] = "", -- Icon for Info
      [vim.diagnostic.severity.HINT] = "", -- Icon for Hint
    },
    numhl = {
      [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
      [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
      -- ... and so on for Info and Hint
    },
  },
})
