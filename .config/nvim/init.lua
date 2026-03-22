-- Load config files

require("options")
require("cmd")
require("keymaps")
require("plugins")

if vim.g.neovide then
    require("neovide")
end

require('livepreview.config').set({
  port = 5500,
  browser = 'default',
  dynamic_root = false,
  sync_scroll = true,
  picker = "",
  address = '127.0.0.1',
})
-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et


