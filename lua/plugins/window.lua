return {
  "anuvyklack/windows.nvim",
  dependencies = {
    "anuvyklack/middleclass", -- windows.nvim 的核心依赖
    "anuvyklack/animation.nvim", -- 可选：提供窗口缩放动画
  },
  cmd = { "WindowsMaximize", "WindowsEqualize", "WindowsToggleAutowidth" }, -- 延迟加载
  keys = {
    -- 将快捷键绑定写在 spec 中，实现按需加载
    { "<C-w>m", "<cmd>WindowsMaximize<cr>", desc = "最大化窗口" },
    { "<C-w>_", "<cmd>WindowsMaximizeVertically<cr>", desc = "垂直最大化" },
    { "<C-w>|", "<cmd>WindowsMaximizeHorizontally<cr>", desc = "水平最大化" },
    { "<C-w>=", "<cmd>WindowsEqualize<cr>", desc = "均分窗口" },
    { "<C-w>t", "<cmd>WindowsToggleAutowidth<cr>", desc = "切换自动宽度" },
  },
  config = function()
    -- ✅ 将全局 Vim 选项的设置放在 config 函数的最外层
    vim.o.winwidth = 10
    vim.o.winminwidth = 10
    vim.o.equalalways = false

    -- 调用插件的 setup，传入插件专属配置
    require("windows").setup({
      animation = { enable = true, duration = 150, easing = "inOutCubic" },
      autowidth = {
        enable = true,
        winwidth = 5,
        whitespace = true,
      },
    })
  end,
}