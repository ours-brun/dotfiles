-- Set <space> as thdde leader key
-- Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- [[Terminal option]]
-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true
-- Set classic vim color
-- vim.o.termguicolors = true

-- Automatic page reload
vim.o.autoread = true
-- [[ Setting options ]]
-- See `:help vim.o`
--  For more options, you can see `:help option-list`
-- Make line numbers default
vim.o.number = true

-- Enable mouse mode
vim.o.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Sync clipboard between OS and Neovim.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- Line wrapping Setting
vim.opt.colorcolumn = ""
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.sidescrolloff = 5

-- Indenting options
vim.o.breakindent = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.copyindent = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.api.nvim_create_autocmd("FileType", {
      pattern = { "r", "rmd" },
      callback = function()
          vim.bo.tabstop = 2
          vim.bo.shiftwidth = 2
          vim.bo.softtabstop = 2
      end,
  })

-- Folding options
vim.wo.foldmethod = 'expr'
vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo.foldenable = false
vim.o.foldlevelstart = 99  -- Don't auto-fold on file open

-- Set the diagnostic off onstart use <leader>#3 to toggle interface
vim.diagnostic.enable(false)

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = 'no'

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

-- Diable middle click
vim.keymap.set({ 'n', 'i', 'v' }, '<MiddleMouse>', '<Nop>')
vim.keymap.set({ 'n', 'i', 'v' }, '<2-MiddleMouse>', '<Nop>')
vim.keymap.set({ 'n', 'i', 'v' }, '<3-MiddleMouse>', '<Nop>')

-- Behavior of building autocompletion
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }

-- Spell checking options
vim.opt.spell = true -- Enable spellchecking
vim.opt.spelllang = { "en", "fr", "es" } -- Set languages

-- Backgroud-color
vim.cmd('hi Normal guibg=#2b2b2b')
vim.cmd('hi NormalNC guibg=#2b2b2b')


