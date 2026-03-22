
-- Disable animations for minimalist behavior
vim.g.neovide_cursor_animation_length = 0
vim.g.neovide_scroll_animation_length = 0
vim.g.neovide_animation_length = 0

-- Set background color to match alacritty
vim.cmd('hi Normal guibg=#2b2b2b guifg=#ffffff')
vim.cmd('hi NormalNC guibg=#2b2b2b guifg=#ffffff')

-- In neovide.lua, add:
vim.g.transparent_groups = {} -- Disable transparent background for neovide

