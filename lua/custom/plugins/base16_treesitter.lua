---
-- base16-nvim 自带 131 个 @capture 定义，但映射很粗：
--   @variable / @variable.builtin 都是 base08（红，看着像报错）
--   @keyword / @keyword.function 同色
--   @punctuation.delimiter 用 base0F（棕），比代码还抢眼
--   部分 capture（@injection.*、@markup.heading.N 等）根本没定义
-- 这里按 base16 调色板重新分配这些 capture，只在 base16 主题下生效。

local M = {}

-- 捕获名 -> { 前景色槽位, 样式 }
-- 槽位取 base16 的 base00..base0F，样式可选 bold/italic/underline
M.captures = {
  -- 变量：base16 原本用 base08(红)，改用默认前景色更耐看
  ['@variable'] = { 'base05' },
  ['@variable.builtin'] = { 'base0C', 'italic' },
  ['@variable.parameter'] = { 'base05' },
  ['@variable.parameter.builtin'] = { 'base0C', 'italic' },
  ['@variable.member'] = { 'base05' },

  -- 函数与调用
  ['@function'] = { 'base0D' },
  ['@function.builtin'] = { 'base0C', 'italic' },
  ['@function.call'] = { 'base0D' },
  ['@function.macro'] = { 'base0C' },
  ['@function.method'] = { 'base0D' },
  ['@function.method.call'] = { 'base0D' },
  ['@constructor'] = { 'base0C' },
  ['@method'] = { 'base0D' },
  ['@method.call'] = { 'base0D' },

  -- 关键字：按语义拆开，function/return/conditional 各自不同色
  ['@keyword'] = { 'base0E' },
  ['@keyword.function'] = { 'base0D' },
  ['@keyword.return'] = { 'base0E' },
  ['@keyword.conditional'] = { 'base0E' },
  ['@keyword.conditional.ternary'] = { 'base0E' },
  ['@keyword.repeat'] = { 'base0A' },
  ['@keyword.coroutine'] = { 'base0D' },
  ['@keyword.import'] = { 'base0D' },
  ['@keyword.operator'] = { 'base0E' },
  ['@keyword.exception'] = { 'base08' },
  ['@keyword.debug'] = { 'base08' },
  ['@keyword.storage'] = { 'base0A' },
  ['@keyword.type'] = { 'base0A' },
  ['@keyword.modifier'] = { 'base0E' },
  ['@keyword.directive'] = { 'base0E' },
  ['@keyword.directive.define'] = { 'base0E' },

  -- 类型
  ['@type'] = { 'base0A' },
  ['@type.builtin'] = { 'base0A', 'italic' },
  ['@type.definition'] = { 'base0A' },
  ['@type.qualifier'] = { 'base0C', 'italic' },

  -- 常量与数字
  ['@constant'] = { 'base09' },
  ['@constant.builtin'] = { 'base09', 'italic' },
  ['@constant.macro'] = { 'base0C' },
  ['@number'] = { 'base09' },
  ['@number.float'] = { 'base09' },
  ['@float'] = { 'base09' },
  ['@boolean'] = { 'base09' },
  ['@character'] = { 'base09' },
  ['@character.special'] = { 'base0F' },
  ['@symbol'] = { 'base0B' },

  -- 字符串
  ['@string'] = { 'base0B' },
  ['@string.documentation'] = { 'base0B' },
  ['@string.escape'] = { 'base0C' },
  ['@string.regex'] = { 'base0C' },
  ['@string.regexp'] = { 'base0C' },
  ['@string.special'] = { 'base0C' },
  ['@string.special.path'] = { 'base0C', 'underline' },
  ['@string.special.symbol'] = { 'base0C' },
  ['@string.special.url'] = { 'base0C', 'underline' },

  -- 注释：base16 原本用 base03，文档注释单独提亮
  ['@comment'] = { 'base03', 'italic' },
  ['@comment.documentation'] = { 'base03', 'italic' },
  ['@comment.note'] = { 'base0C' },
  ['@comment.warning'] = { 'base0A' },
  ['@comment.error'] = { 'base08' },
  ['@comment.hint'] = { 'base0D' },
  ['@comment.info'] = { 'base0D' },
  ['@comment.todo'] = { 'base0A' },

  -- 运算符与标点：base16 原本给标点 base0F(棕)，改轻；
  -- 运算符用 base0C，和同为 base05 的变量区分开
  ['@operator'] = { 'base0C' },
  ['@punctuation.delimiter'] = { 'base04' },
  ['@punctuation.bracket'] = { 'base04' },
  ['@punctuation.special'] = { 'base0C' },

  -- 其他标识类
  ['@variable.parameter'] = { 'base05' },
  ['@property'] = { 'base0C' },
  ['@field'] = { 'base05' },
  ['@attribute'] = { 'base0A' },
  ['@label'] = { 'base0A' },
  ['@namespace'] = { 'base0C' },
  ['@module'] = { 'base0C' },
  ['@module.builtin'] = { 'base0C', 'italic' },
  ['@class'] = { 'base0A' },
  ['@struct'] = { 'base0A' },
  ['@enum'] = { 'base0A' },
  ['@interface'] = { 'base0A' },
  ['@enumMember'] = { 'base09' },
  ['@event'] = { 'base05' },
  ['@modifier'] = { 'base05' },
  ['@decorator'] = { 'base0C' },
  ['@parameter'] = { 'base05' },
  ['@parameter.reference'] = { 'base05' },
  ['@exception'] = { 'base08' },
  ['@error'] = { 'base08' },
  ['@preproc'] = { 'base0A' },
  ['@include'] = { 'base0D' },
  ['@define'] = { 'base0E' },
  ['@macro'] = { 'base0C' },
  ['@repeat'] = { 'base0A' },
  ['@conditional'] = { 'base0E' },
  ['@debug'] = { 'base08' },
  ['@storageclass'] = { 'base0A' },
  ['@annotation'] = { 'base0F' },
  ['@tag'] = { 'base0A' },
  ['@tag.attribute'] = { 'base0A' },
  ['@tag.delimiter'] = { 'base04' },
  ['@text'] = { 'base05' },
  ['@text.literal'] = { 'base05' },
  ['@text.reference'] = { 'base05' },
  ['@text.title'] = { 'base0D', 'bold' },
  ['@text.strong'] = { 'base05', 'bold' },
  ['@text.emphasis'] = { 'base05', 'italic' },
  ['@text.strike'] = { 'base05', 'strikethrough' },
  ['@text.underline'] = { 'base05', 'underline' },
  ['@text.uri'] = { 'base0C', 'underline' },
  ['@text.math'] = { 'base09' },
  ['@text.environment'] = { 'base0C' },
  ['@text.environment.name'] = { 'base0A' },
  ['@text.note'] = { 'base0C' },
  ['@text.danger'] = { 'base08' },
  ['@text.warning'] = { 'base0A' },
  ['@text.todo'] = { 'base0A' },
  ['@text.diff.add'] = { 'base0B' },
  ['@text.diff.delete'] = { 'base08' },
  ['@markup.heading'] = { 'base0D', 'bold' },
  ['@markup.italic'] = { 'base05', 'italic' },
  ['@markup.strong'] = { 'base05', 'bold' },
  ['@markup.strikethrough'] = { 'base05', 'strikethrough' },
  ['@markup.quote'] = { 'base0C' },
  ['@markup.list'] = { 'base0C' },
  ['@markup.list.checked'] = { 'base0B' },
  ['@markup.list.unchecked'] = { 'base0C' },
  ['@markup.raw'] = { 'base05' },
  ['@markup.raw.block'] = { 'base09' },
  ['@markup.link'] = { 'base0C' },
  ['@markup.link.label'] = { 'base0C' },
  ['@markup.link.url'] = { 'base0C', 'underline' },
  ['@injection.content'] = { 'base05' },
  ['@injection.language'] = { 'base0C' },
  ['@diff.plus'] = { 'base0B' },
  ['@diff.minus'] = { 'base08' },
  ['@diff.delta'] = { 'base09' },
}

-- 只有 base16 主题才覆盖：看当前 colors_name 是否是 base16-*
function M.is_base16() return (vim.g.colors_name or ''):match '^base16%-' ~= nil end

function M.apply()
  if not M.is_base16() then return end

  local ok, colors = pcall(require, 'base16-colorscheme')
  if not ok or not colors or not colors.colors then return end
  local pal = colors.colors

  for capture, spec in pairs(M.captures) do
    local color = pal[spec[1]]
    if color then
      local hl = { fg = color }
      if spec[2] then hl[spec[2]] = true end
      vim.api.nvim_set_hl(0, capture, hl)
    end
  end
end

-- 主题加载后覆盖；base16 切走时不需要恢复，:colorscheme 会重置所有高亮
vim.api.nvim_create_autocmd('ColorScheme', {
  desc = 'base16 treesitter 适配',
  callback = M.apply,
})

return M
