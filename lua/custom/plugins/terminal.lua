-- Ctrl+\ 开关底部终端：同一 buffer 复用。
-- 注意：t 模式映射 <C-\> 后，<C-\><C-n> 退出终端模式会失效，
-- 终端内退回 normal 模式请用 <Esc><Esc>（init.lua 已配置）。

local term = { buf = nil, win = nil }

local function open_term()
  vim.cmd 'botright 15split'
  term.win = vim.api.nvim_get_current_win()
  if term.buf and vim.api.nvim_buf_is_valid(term.buf) then
    vim.api.nvim_win_set_buf(term.win, term.buf)
  else
    vim.cmd 'terminal'
    term.buf = vim.api.nvim_get_current_buf()
  end
  vim.cmd 'startinsert'
end

local function toggle_term()
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    if vim.api.nvim_get_current_win() == term.win then
      -- 焦点就在终端里：隐藏
      vim.api.nvim_win_hide(term.win)
      term.win = nil
    else
      -- 终端还开着但焦点在别处：直接跳过去
      vim.api.nvim_set_current_win(term.win)
      vim.cmd 'startinsert'
    end
  else
    term.win = nil
    open_term()
  end
end

vim.keymap.set({ 'n', 't' }, '<C-\\>', toggle_term, { desc = 'Toggle terminal', silent = true })
