vim.lsp.set_log_level("debug")
vim.opt.number = true
vim.opt.relativenumber = false
vim.loader.enable()
vim.o.ignorecase = true
vim.o.updatetime = 250
vim.o.laststatus = 3;
vim.o.winborder = 'single'
vim.opt.cursorline = true

vim.opt.fillchars:append({ eob = "~", fold= " ",foldopen= "",foldsep= " ",foldclose= "" })
vim.g.ai_cmp = false
vim.diagnostic.config({ virtual_text = true })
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
