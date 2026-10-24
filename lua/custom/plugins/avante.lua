-- Avante：AI 助手 + Tab ghost text（provider: DeepSeek）
-- ponytail: 只装必需依赖；API key 走环境变量 DEEPSEEK_API_KEY（不写进仓库）

vim.pack.add {
  'https://github.com/yetone/avante.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/ColinKennedy/mega.cmdparse',
  'https://github.com/ColinKennedy/mega.logging',
  'https://github.com/folke/snacks.nvim',
}

require('avante').setup {
  provider = 'deepseek',

  behaviour = {
    auto_suggestions = true, -- 插入模式停顿 ~600ms 后自动出 ghost text
  },

  mappings = {
    suggestion = {
      accept = '<Tab>', -- 有 AI 建议时接受；没有建议时 avante 会把 Tab 透传出去
      next = '<M-]>', -- 下一条建议
      prev = '<M-[>', -- 上一条建议
      dismiss = '<C-]>', -- 丢弃当前建议
    },
  },
}
