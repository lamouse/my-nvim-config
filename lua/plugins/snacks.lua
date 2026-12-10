 return {
  "folke/snacks.nvim",
	  priority = 1000,
	  lazy = false,
	  ---@type snacks.Config
	  opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		bigfile = { enabled = true },
		dashboard = { enabled = true },
		explorer = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		picker = { enabled = true },
		notifier = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		image = {
		  enabled = false,
		  -- 只保留你需要的格式，去掉 pdf 等不需要的格式
		  formats = { "png", "jpg", "jpeg", "gif", "webp" },
		  
		  -- 如果你不需要文档渲染功能，可以关掉这些检测
		  doc = {
			pdf = false,       -- 禁用 PDF 渲染 (消除 gs 报错)
			latex = false,     -- 禁用 LaTeX 渲染 (消除 tectonic 报错)
			mermaid = false,   -- 禁用 Mermaid 渲染 (消除 mmdc 报错)
		  },
		},
	  },
	  terminal = {
		  win = {
			border = "rounded", -- 圆角边框，提升视觉体验
			width = 0.8,        -- 悬浮窗宽度（占屏幕 80%）
			height = 0.6,       -- 悬浮窗高度（占屏幕 60%）
		  },
		},
		keys = {
			-- 绑定快捷键，按下时才真正加载终端实例
			{ "<C-p>", function() Snacks.picker.files({ cwd = vim.fn.getcwd() }) end, desc = "查找文件" },
			{ "<C-f>", function() Snacks.picker.buffers() end, desc = "查找缓冲区 (Buffers)" },
			{ "<S-f>", function() Snacks.picker.grep() end, desc = "全局搜索内容 (Grep)" },
			{ "<C-r>", function() Snacks.picker.recent() end, desc = "查找最近打开的文件 (Recent)" },
			{ "<leader>fT", function() Snacks.terminal(nil, { cwd = vim.fn.getcwd() }) end, desc = "终端 (项目根目录)" },
			{ "<C-t>", function() Snacks.terminal() end, desc = "终端 (当前目录)" },
            {"<leader>cc", function() Snacks.picker.commands() end, desc = "命令查找"},
            {"<leader>hh", function () Snacks.picker.help() end, desc = "帮助"},
		  },
	}
