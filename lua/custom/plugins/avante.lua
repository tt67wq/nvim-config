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

-- ponytail: 兜住 DeepSeek 新模型不按 avante 要求的 JSON 回复的情况。
-- 建议请求里缓冲区的 path 是空的（avante suggestion.lua 写死 path = ""），
-- 模型会以为文件不存在而想先查文件；但这个请求没声明任何工具，
-- 于是 DeepSeek-V4.1-Flash 把工具调用当正文吐成 DSML：
--   <｜｜DSML｜｜ invoke name="view"> ... </｜｜DSML｜｜ calls>
-- avante 的解码器只认 JSON，解析失败就 Utils.error -> ERROR 级 vim.notify ->
-- nvim_err_writeln，插入模式下直接弹 "Press ENTER or type command to continue"。
-- 这里把 DSML 段剔掉；剔完没有 '[' 就回空列表，让解码器安静地认为"没有建议"。
-- ponytail: 上游能解析 DSML 后删掉这段。
local Utils = require 'avante.utils'
local Llm = require 'avante.llm'
local orig_stream = Llm.stream
Llm.stream = function(opts)
  if opts.mode ~= 'suggesting' then return orig_stream(opts) end
  local on_chunk, on_stop = opts.on_chunk, opts.on_stop
  local buf = ''
  opts.on_chunk = function(chunk) buf = buf .. chunk end
  opts.on_stop = function(stop_opts)
    local cleaned = buf:gsub('<[^>]-DSML[^>]-calls>.-</[^>]-DSML[^>]-calls>', '')
    cleaned = Utils.trim_think_content(cleaned)
    if not cleaned:find('[', 1, true) then cleaned = '[]' end
    if on_chunk then on_chunk(cleaned) end
    if on_stop then on_stop(stop_opts) end
  end
  return orig_stream(opts)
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
