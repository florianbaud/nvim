vim.g.netrw_banner = 0

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.wrap = false
vim.opt.smartindent = true
vim.opt.inccommand = "split"

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.laststatus = 3

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath "data" .. "/undodir"
vim.opt.undofile = true

vim.opt.completeopt = "menuone,longest,noinsert"
vim.opt.pummaxwidth = 100
vim.opt.shortmess:append "c"
vim.opt.clipboard:append "unnamedplus"
-- vim.g.clipboard = {
--   name = "OSC 52",
--   copy = {
--     ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
--     ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
--   },
-- }
vim.opt.isfname:append "@-@"
-- vim.opt.guicursor = ""
vim.opt.scrolloff = 8
vim.opt.cmdheight = 0

vim.opt.colorcolumn = "0"
vim.opt.signcolumn = "yes"

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  callback = function()
    vim.hl.on_yank()
  end,
})
