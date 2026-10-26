-- 主题管理：启动时随机挑一个，<leader>ts 手动切换
-- ponytail: 复用已装好的插件的现成 colors/ 文件，不再引入新的主题插件
-- base16-nvim 自带 367 个 base16-* 主题，这里只把主流色系的挑进轮换，其余用 <leader>ts 手选

vim.pack.add {
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/vim-scripts/tango-morning.vim',
  -- 显式给 name：URL 末段是 neovim，否则插件目录会被命名成 neovim
  { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
  'https://github.com/RRethy/base16-nvim',
}

-- 每项为 { 主题名, 背景深浅 }
-- 背景必须在加载前设好：rose-pine 按 vim.o.background 选调色板，
-- base16 干脆不设该选项，而 lualine/snacks 又按该选项选深浅样式
local schemes = {
  { 'tango-morning', 'light' },
  { 'tokyonight-day', 'light' },
  { 'tokyonight-moon', 'dark' },
  { 'tokyonight-night', 'dark' },
  { 'tokyonight-storm', 'dark' },

  -- 用 rose-pine-main 而不是裸 rose-pine：裸名不传 variant，会跟着 vim.o.background 变
  { 'rose-pine-main', 'dark' },
  { 'rose-pine-dawn', 'light' },
  { 'rose-pine-moon', 'dark' },

  { 'base16-tokyo-night-dark', 'dark' },
  { 'base16-tokyo-night-moon', 'dark' },
  { 'base16-gruvbox-dark', 'dark' },
  { 'base16-gruvbox-light-medium', 'light' },
  { 'base16-nord', 'dark' },
  { 'base16-onedark', 'dark' },
  { 'base16-solarized-dark', 'dark' },
  { 'base16-solarized-light', 'light' },
  { 'base16-tomorrow', 'light' },
  { 'base16-tomorrow-night', 'dark' },
  { 'base16-rose-pine-moon', 'dark' },
  { 'base16-rose-pine-dawn', 'light' },
  { 'base16-material', 'dark' },
  { 'base16-material-palenight', 'dark' },
  { 'base16-dracula', 'dark' },
  { 'base16-mocha', 'dark' },
  { 'base16-cupcake', 'light' },
  { 'base16-ocean', 'dark' },
  { 'base16-ayu-dark', 'dark' },
  { 'base16-one-light', 'light' },
}

-- base16 主题的 treesitter 适配：必须在本文件加载主题前注册好 ColorScheme 钩子，
-- 而 custom/plugins 的加载顺序（vim.fs.dir）不保证，所以这里显式 require
require 'custom.plugins.base16_treesitter'

-- 同步 'background'：base16 等主题不设该选项，而 lualine/snacks 按它选深浅样式。
-- ColorScheme 事件在主题加载完后触发，Normal 已是最终底色。
-- 每次启动随机一个（randomseed 必须每次重设，否则每次都是同一个）
vim.api.nvim_create_autocmd('ColorScheme', {
  desc = '按主题实际底色同步 background',
  callback = function()
    local bg = vim.api.nvim_get_hl(0, { name = 'Normal' }).bg
    if not bg or bg == 0 then return end
    local r, g, b = (bg >> 16) & 0xff, (bg >> 8) & 0xff, bg & 0xff
    local want = (0.299 * r + 0.587 * g + 0.114 * b) > 110 and 'light' or 'dark'
    if want ~= vim.o.background then vim.o.background = want end
  end,
})

math.randomseed(os.time() + os.clock() * 1000 % 1000)
local pick = schemes[math.random(#schemes)]
-- 先设再加载：rose-pine 之类按 background 选调色板
vim.o.background = pick[2]
vim.cmd.colorscheme(pick[1])

-- 手动切换入口：Telescope colorscheme 列表
vim.keymap.set('n', '<leader>ts', function() require('telescope.builtin').colorscheme() end, { desc = 'Switch [T]heme (colorscheme)' })
