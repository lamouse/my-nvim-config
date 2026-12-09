return -- 使用 lazy.nvim 安装示例
{
  "stevearc/aerial.nvim",
  dependencies = {
	"nvim-treesitter/nvim-treesitter",
	"nvim-tree/nvim-web-devicons"
  },
  config = function()
    require("aerial").setup({
      backends = { "lsp", "treesitter" }, -- 优先 Treesitter，回退 LSP
      filter_kind = false,
      layout = {
        resize_to_content = false,
        min_width = 0.15,
        width = 0.15,
        placement = "edge",
        default_direction = "prefer_right",
      },
      show_guides = true, -- 👈 启用缩进引导线（分割线）
      guide_chars = "│ ─├─└", -- 默认值，可自定义
      autojump = true,
    })
    vim.keymap.set("n", "<leader>o", "<cmd>AerialToggle!<CR>")
  end,
  -- 如果使用懒加载
  keys = { "<leader>o" },
}