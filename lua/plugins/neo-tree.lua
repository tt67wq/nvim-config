return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- 默认显示隐藏文件（H 仍可切换）
      },
    },
    window = {
      mappings = {
        -- LazyVim 默认 Y 已复制绝对路径，这里重写并加通知
        ["Y"] = {
          function(state)
            local path = state.tree:get_node().path or state.tree:get_node():get_id()
            vim.fn.setreg("+", path, "c")
            vim.notify("Copied: " .. path)
          end,
          desc = "Copy absolute path",
        },
        -- gy 复制相对路径
        ["gy"] = {
          function(state)
            local path = state.tree:get_node().path or state.tree:get_node():get_id()
            local root = state.path or vim.uv.cwd()
            local rel = path
            if path:find(root, 1, true) == 1 then
              rel = path:sub(#root + 2)
              if rel == "" then
                rel = "."
              end
            end
            vim.fn.setreg("+", rel, "c")
            vim.notify("Copied relative path: " .. rel)
          end,
          desc = "Copy relative path",
        },
      },
    },
  },
}
