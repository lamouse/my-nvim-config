return {
  "tanvirtin/vgit.nvim",
  -- 依赖项：vgit 需要这两个插件支持
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  -- 懒加载：进入 Vim 后延迟加载，不拖慢启动速度
  event = "VeryLazy",
  
  -- 使用 opts 传递配置，lazy.nvim 会自动调用 setup(opts)
  opts = {
    keymaps = {
      -- 建议：避免使用 <C-k>，它常用于 LSP 签名提示
      -- 这里改用 <leader>gj / <leader>gk 来跳转 hunk
      ['n <leader>gj'] = function() require('vgit').hunk_down() end,
      ['n <leader>gk'] = function() require('vgit').hunk_up() end,
      
      ['n <leader>gbh'] = function() require('vgit').buffer_hunk_preview() end,
      ['n <leader>gbb'] = function() require('vgit').buffer_blame_preview() end,
      ['n <leader>gbd'] = function() require('vgit').buffer_diff_preview() end,
      ['n <leader>gbf'] = function() require('vgit').buffer_history_preview() end, -- 修正了原代码中重复的 gbh
      ['n <leader>gg']  = function() require('vgit').buffer_gutter_blame_preview() end,
      ['n <leader>gpd'] = function() require('vgit').project_diff_preview() end,
      ['n <leader>gtd'] = function() require('vgit').toggle_diff_preference() end,
      ['n <leader>gtb'] = function() require('vgit').toggle_live_blame() end,
      ['n <leader>gtg'] = function() require('vgit').toggle_live_gutter() end,
    },
    live_blame = {
      enabled = false,
    },
    live_gutter = {
      enabled = true,
      edge_navigation = true,
    },
    authorship_code_lens = {
      enabled = true,
    },
  },
}