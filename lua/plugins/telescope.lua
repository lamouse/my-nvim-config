return {
   "nvim-telescope/telescope.nvim",
    --tag = "0.1.8",
    version = '*',
    dependencies = { 
		"nvim-lua/plenary.nvim",
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	},
  keys = {
    -- 将快捷键绑定直接写在 spec 中，实现真正的按需加载
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope live grep" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope help tags" },
    { "<leader>fm", "<cmd>Telescope marks<cr>", desc = "Telescope marks" },
  },
  opts = {
    defaults = {
      -- 可以在这里添加全局配置，例如忽略 .git 目录
      file_ignore_patterns = { ".git/", "node_modules/" },
    },
    pickers = {
      find_files = {
        theme = "dropdown", -- 文件查找使用下拉主题，更符合直觉
        previewer = false,  -- 默认关闭预览，提升启动速度
      },
    },
  },
}