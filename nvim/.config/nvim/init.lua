--- NEOVIM CONFIG ---

-- General {{{

vim.o.scrolloff = 3
vim.o.sidescroll = 5
-- vim.o.relativenumber = true
vim.o.number = true
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.smartindent = true
vim.o.termguicolors = true
vim.o.wrap = false
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.wildmenu = false
-- vim.o.wildignorecase = true
-- vim.o.wildoptions = { "pum", "fuzzy" }
vim.o.fileencoding = "utf-8"
vim.o.foldmethod = "marker"
vim.o.foldlevel = 0
vim.o.foldlevelstart = 0
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.list = true
vim.o.listchars = {
  tab = "  ",
  trail = " ",
  nbsp = "␣",
  extends = "",
  precedes = ""
}

-- }}}

-- Keybindings {{{

vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

vim.keymap.set('n', '<leader>v', ':rightbelow vsplit<CR> :Ex<CR>')
vim.keymap.set('n', '<C-w>v', ':rightbelow vsplit<CR> :Ex<CR>')
vim.keymap.set('n', '<leader>s', ':rightbelow split<CR> :Ex<CR>')
vim.keymap.set('n', '<C-w>s', ':rightbelow split<CR> :Ex<CR>')

vim.keymap.set('n', '<leader>q', '<C-w>q')
vim.keymap.set('n', '<leader>r', '<C-w>r')

vim.keymap.set('n', '<leader>n', ':Ex<CR>')

vim.keymap.set('n', '<leader>ts', ':lua vim.treesitter.start()<CR>')

vim.keymap.set('n', 'K'  , 'i<CR><Esc>k$')

-- }}}

-- Plugins {{{

vim.pack.add({ 
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'master' },
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/brenoprata10/nvim-highlight-colors',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/folke/which-key.nvim',
  'https://github.com/rose-pine/neovim',
})

require('nvim-highlight-colors').setup()
require('lualine').setup()
require('which-key').setup({ preset = 'modern', delay = 1000 })
require('nvim-treesitter.configs').setup({
  ensure_installed = { 'lua', 'markdown', 'commonlisp' },
  sync_install = true,
  auto_install = true,
  highlight = { enable = true, additional_vim_regex_highlighting = false }
})
require('rose-pine').setup()

vim.cmd('colorscheme rose-pine-moon')

require('blink.cmp').setup({
  keymap = { preset = 'default' },
  sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
  cmdline = { keymap = { preset = 'inherit' }, completion = { menu = { auto_show = true } } },
})

--}}}

-- Functions {{{

vim.api.nvim_create_user_command('Reload', function()
  vim.cmd('source $MYVIMRC')
  print('Config reloaded!')
end, {})

-- if vim.bo.filetype == "ron" then
--   vim.opt_local.commentstring = '// %s'
-- end


-- vim.api.nvim_create_autocmd('VimEnter', {
--   callback = function()
--     print('Config test')
--   end,
-- })

-- if vim.treesitter.language.add('ron') then
--   vim.treesitter.start(buffnr, 'ron')
-- end



-- }}}
