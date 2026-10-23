-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Auto-reload files changed outside Neovim on focus/enter/idle
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  pattern = "*",
  command = "checktime",
})

-- 中文文档不做英文拼写检查：LazyVim 默认给 markdown/text 等开 spell，
-- 但 spelllang=en 且没有中文词典，中文会被全部标成拼写错误（红波浪线）。
-- ponytail: 按缓冲区是否含非 ASCII 判断，含中文就关掉拼写检查（英文文档不受影响）。
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "text", "plaintex", "typst", "gitcommit", "markdown" },
  callback = function()
    if vim.fn.match(vim.fn.getline(1, "$"), "[^ -~]") >= 0 then
      vim.opt_local.spell = false
    end
  end,
})
