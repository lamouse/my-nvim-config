return{
  { 
    "williamboman/mason.nvim",
     opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    },
    config = function()
		require("mason").setup()
	end
  },

  -- 3. Mason 与 LSP 的桥接器 (使用新版语法)
  { 
    "mason-org/mason-lspconfig.nvim",
    dependencies = { 
      "neovim/nvim-lspconfig",
      "williamboman/mason.nvim"
    },
    opts = {
      -- 使用新版的 automatic_enable 替代旧版的 setup_handlers
      automatic_enable = true, 
    },
  },

  -- 4. clangd 扩展功能
  { 
    "p00f/clangd_extensions.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    opts = {},
  },
}