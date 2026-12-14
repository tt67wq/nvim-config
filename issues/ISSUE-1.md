# ISSUE-1 — vim.pack lock_sync 使共享安装目录插件被自动补回 lockfile

- status: closed
- source: nvim-pi1 blocked 回报（nvim-slim-1）
- 现象：删除插件配置并手删 lockfile 条目后，nvim 0.13 启动时 vim.pack lock_sync 扫描共享安装目录，把磁盘上仍存在的插件补回 lockfile 并计入 vim.pack.get()，验收必红。
- 根因：vim.pack 以磁盘安装目录为事实源之一；正规卸载是 vim.pack.del()（删磁盘文件），lockfile 不该手改。
- 解决：验收环境隔离 XDG_DATA_HOME（APFS clone pack 目录副本、副本中删 6 插件），共享目录未动。conductor 定夺 2026-12-14。
- 影响主配置：合并后首次启动 vim.pack 仍会把磁盘残留插件计入 get()；正规清理需在主配置跑 vim.pack.del() 删那 6 个目录（2026-12-14 用户确认，已执行 vim.pack.del()，磁盘 25→19，lockfile 19，列表无僵尸条目）。
