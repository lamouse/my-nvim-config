return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    icons = {
      breadcrumb = "»",
      separator = "➜",
      group = "+",
    },
  },
  config = function(_, opts)
    -- timeoutlen 是 Neovim 全局选项，不在 which-key 的 setup 里
    vim.o.timeoutlen = 300
    require("which-key").setup(opts)
  end,
}