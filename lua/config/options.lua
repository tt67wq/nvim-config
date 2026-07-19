-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Auto-reload files changed outside Neovim
vim.opt.autoread = true

-- Remove GUI scrollbars/menus/toolbars to maximize usable area
vim.opt.guioptions:remove({ "m", "T", "r", "L" })

-- Neovide: remove window padding
if vim.g.neovide then
  vim.g.neovide_padding_top = 0
  vim.g.neovide_padding_bottom = 0
  vim.g.neovide_padding_left = 0
  vim.g.neovide_padding_right = 0
end
