-- [[ Keymaps ]]
--  See `:help vim.keymap.set()`

-- 
vim.keymap.set("n", "<BS>", "<leader>", { remap = true })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Disable middle click
vim.keymap.set({ 'n', 'i', 'v' }, '<MiddleMouse>', '<Nop>')
vim.keymap.set({ 'n', 'i', 'v' }, '<2-MiddleMouse>', '<Nop>')
vim.keymap.set({ 'n', 'i', 'v' }, '<3-MiddleMouse>', '<Nop>')
vim.keymap.set({ 'n', 'i', 'v' }, '<4-MiddleMouse>', '<Nop>')

-- Special dash keymaps
-- Toggle visual helper

-- Toggle cursor column
vim.keymap.set({ 'n', 'i', 'v' }, '<leader>#1', '<ESC>:set cursorcolumn!<CR>', { desc = 'Toggle the Cursor Column' })

-- Toggle highlight indent
vim.keymap.set({ 'n', 'i', 'v' }, '<leader>#2', '<ESC>:IBLToggle<CR>', { desc = 'Toggle indent Highlighting ' })

-- Toggle diagnostics (LSP errors/warnings)
vim.keymap.set({ 'n', 'i', 'v' }, '<leader>#3', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = 'Toggle Diagnostics' })

-- Toggle special menu

-- Utilities
-- Copy the current file path to the register/clipboard
vim.keymap.set({ 'n', 'i', 'v' }, '<leader>#4', '<ESC>:let @+ = expand("%:p")<CR>', { desc = 'Copy File Path' })

-- Alt key keymaps
-- Autocompletion shortcut
vim.keymap.set({ 'i' }, '<M-f>', '<C-x><C-f>', { desc = 'Files completion' })
vim.keymap.set({ 'i' }, '<M-o>', '<C-x><C-o>', { desc = 'Omni completion' })
vim.keymap.set({ 'i' }, '<M-l>', '<C-x><C-l>', { desc = 'Lines completion' })


-- Function key keymaps
-- Tagbar mappings
vim.keymap.set({ 'n', 'i', 'v' }, '<F8>', '<ESC>:TagbarToggle<CR>', { desc = 'Toggle Tagbar' })
-- option
vim.g.tagbar_autofocus = true
vim.g.tagbar_autoclose = true

-- Toggle Files manager
--  Neotree
vim.keymap.set({ 'n', 'i', 'v' }, '<C-F9>', '<ESC>:Neotree toggle<CR>', { desc = 'Toggle Tagbar' })
-- Yazi
vim.keymap.set({ 'n', 'i', 'v' }, '<F9>', '<ESC>:Yazi<CR>', { desc = 'Open Yazk' })

-- Toggle Treesitter Tree
vim.keymap.set({ 'n', 'i', 'v' }, '<F10>', '<ESC>:InspectTree<CR>', { desc = 'Toggle Treesitter Tree-view' })

-- View data.frame
vim.keymap.set('n', '<leader>vg', function()
    local obj = vim.fn.expand('<cword>')
    require('r.send').cmd('view_ext(' .. obj .. ', "gnumeric")')
end, { buffer = 0, desc = 'View in Gnumeric' })
vim.keymap.set('n', '<leader>vs', function()
    local obj = vim.fn.expand('<cword>')
    require('r.send').cmd('view_ext(' .. obj .. ', "sc-im")')
end, { buffer = 0, desc = 'View in SC-IM' })
vim.keymap.set('n', '<leader>vd', function()
    local obj = vim.fn.expand('<cword>')
    require('r.send').cmd('view_ext(' .. obj .. ', "vd")')
end, { buffer = 0, desc = 'View in SC-IM' })
vim.keymap.set('n', '<leader>vt', function()
    local obj = vim.fn.expand('<cword>')
    require('r.send').cmd('view_nvim(' .. obj .. ')')
end, { buffer = 0, desc = 'View in neovim' })

-- Remap build-in autocompletion (not ready yet)
-- vim.keymap.set('i', '<C-space>', '<C-x>', { desc = 'Start full line aucompletion', remap = true })


