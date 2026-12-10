return {
  "folke/noice.nvim",
  event = "VeryLazy", -- 延迟加载，确保不影响编辑器启动速度
  dependencies = {
    "MunifTanjim/nui.nvim", -- 核心依赖：用于绘制浮动窗口和 UI 元素
    "rcarriga/nvim-notify", -- 可选：如果你还想替换掉默认的 :notify 提示
  },
  opts = {
	  lsp = {
		override = {
		  ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
		  ["vim.lsp.util.stylize_markdown"] = true,
		  ["cmp.entry.get_documentation"] = true, -- 如果你用了 nvim-cmp
		},
	  },
    -- 这里可以放你的自定义配置
    presets = {
      bottom_search = true,         -- 将搜索栏移到底部（更符合直觉）
      command_palette = true,       -- 将命令面板美化成类似 VSCode 的样式
      long_message_to_split = true, -- 长消息自动在下方分割窗口显示，不再需要按回车
    },
  },
}