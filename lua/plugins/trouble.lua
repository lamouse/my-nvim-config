return {
  "folke/trouble.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- 声明图标依赖
  cmd = "Trouble", -- 延迟加载：只有在调用 Trouble 命令时才加载插件
  opts = {
    position = "bottom", -- 窗口位置：bottom, top, left, right
    height = 10, -- 高度（行数）
    width = 50, -- 宽度（列数）
    icons = true, -- 显示图标
    mode = "workspace_diagnostics", -- 默认模式
    auto_open = false, -- 是否自动打开
    auto_close = false, -- 是否自动关闭
    auto_preview = true, -- 自动预览
  },
  keys = {
    -- 将快捷键绑定直接写在 spec 中，实现真正的按需加载
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "诊断列表 (Trouble)" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "当前缓冲区诊断 (Trouble)" },
    { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "符号列表 (Trouble)" },
    { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP 定义/引用 (Trouble)" },
    { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "位置列表 (Trouble)" },
    { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "快速修复列表 (Trouble)" },
  },
}