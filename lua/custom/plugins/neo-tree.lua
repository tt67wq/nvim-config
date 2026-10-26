-- Neo-tree 文件树 + 从旧 LazyVim 配置迁移过来的键位
-- ponytail: 自己完整 setup 一次，不 require 'kickstart.plugins.neo-tree'，避免两次 setup 互相覆盖映射

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  filesystem = {
    filtered_items = {
      visible = true, -- 默认显示隐藏文件（H 仍可切换）
    },
    -- 打开/切换文件时自动在树里展开并定位到该文件（树已打开时才生效）。
    -- leave_dirs_open = true：自动展开的目录保持展开，不会被下一次切换收起。
    follow_current_file = {
      enabled = true,
      leave_dirs_open = true,
    },
    window = {
      mappings = {
        ['\\'] = 'close_window',
        -- neo-tree 默认把 <space> 映射成 toggle_node，buffer-local 映射会盖过
        -- 全局 leader 前缀，导致树内 <leader>s... 等搜索键全部失效。置空后回落到全局映射。
        ['<space>'] = 'none',
        -- Y 复制绝对路径
        ['Y'] = {
          function(state)
            local path = state.tree:get_node().path or state.tree:get_node():get_id()
            vim.fn.setreg('+', path, 'c')
            vim.notify('Copied: ' .. path)
          end,
          desc = 'Copy absolute path',
        },
        -- gy 复制相对路径
        ['gy'] = {
          function(state)
            local path = state.tree:get_node().path or state.tree:get_node():get_id()
            local root = state.path or vim.uv.cwd()
            local rel = path
            if path:find(root, 1, true) == 1 then
              rel = path:sub(#root + 2)
              if rel == '' then rel = '.' end
            end
            vim.fn.setreg('+', rel, 'c')
            vim.notify('Copied relative path: ' .. rel)
          end,
          desc = 'Copy relative path',
        },
      },
    },
  },
}
