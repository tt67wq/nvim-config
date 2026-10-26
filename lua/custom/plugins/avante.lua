-- Avante：AI 助手 + Tab ghost text（provider: DeepSeek）
-- ponytail: 只装必需依赖；API key 走环境变量 DEEPSEEK_API_KEY（不写进仓库）

vim.pack.add {
  'https://github.com/yetone/avante.nvim',
  'https://github.com/ColinKennedy/mega.cmdparse',
  'https://github.com/ColinKennedy/mega.logging',
  'https://github.com/folke/snacks.nvim',
}

-- ponytail: 绕过 avante 上游 bug（show() 里 current_lines 是补齐 buffer 之前的快照）。
-- AI 一次建议的行数超过文件剩余行数时 current_lines[i] 为 nil，报 "attempt to get length of local 'old_line'"。
-- 崩在画 TO_BE_DELETED 高亮那一步，ghost text 本身已经画出来了，所以这里只吞掉这个错。
-- ponytail: 上游修好后删掉这段。
local Suggestion = require 'avante.suggestion'
local show = Suggestion.show
function Suggestion:show()
  local ok, err = pcall(show, self)
  if not ok and not tostring(err):find('old_line', 1, true) then error(err) end
end

require('avante').setup {
  provider = 'deepseek',

  -- DeepSeek 已下架 deepseek-chat/deepseek-reasoner，旧名会被静默降级到 deepseek-flash。
  -- 写死模型名，别让服务端再悄悄换。
  providers = {
    deepseek = { model = 'deepseek-flash' },
  },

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
