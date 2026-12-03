-- general options
vim.opt.number = true
vim.opt.numberwidth = 1
vim.opt.encoding = 'utf-8'
vim.opt.showmatch = true
vim.opt.shiftwidth = 2
vim.opt.autoindent = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.relativenumber = false
vim.opt.showmode = false
vim.opt.completeopt = 'menu,menuone,noselect'
vim.opt.cursorline = true
vim.opt.swapfile = false
vim.opt.showtabline = 2
vim.opt.background = 'dark'
vim.opt.mouse = ''
vim.o.winborder = 'rounded'

vim.opt.clipboard:append('unnamedplus')
vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
    ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
  },
}

-- quickfix window size
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'qf',
  callback = function()
    vim.cmd('resize 3')
  end,
})

-- colorscheme configs
vim.cmd('colorscheme mfd-lumon')
vim.cmd('syntax enable')

-- config clear background
require('transparent').clear_prefix('NvimTree')
require('transparent').clear_prefix('NormalFloat')
require('transparent').clear_prefix('FloatBorder')
require('transparent').clear_prefix('FzfLua')
