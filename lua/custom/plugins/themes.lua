-- 主题管理：启动时随机挑一个，<leader>ts 手动切换
-- ponytail: 复用已装好的 2 个插件的现成 colors/ 文件，不再引入新的主题插件

vim.pack.add {
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/vim-scripts/tango-morning.vim',
}

local schemes = {
  'tango-morning', -- light
  'tokyonight-day', -- light
  'tokyonight-moon', -- dark
  'tokyonight-night', -- dark
  'tokyonight-storm', -- dark
}

-- 每次启动随机一个（randomseed 必须每次重设，否则每次都是同一个）
math.randomseed(os.time() + os.clock() * 1000 % 1000)
vim.cmd.colorscheme(schemes[math.random(#schemes)])

-- 手动切换入口：Telescope colorscheme 列表
vim.keymap.set('n', '<leader>ts', function()
  require('telescope.builtin').colorscheme()
end, { desc = 'Switch [T]heme (colorscheme)' })
