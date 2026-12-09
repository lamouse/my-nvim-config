return {
  -- 1. LSP 配置引擎 (提供各语言的默认配置数据)
  {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    dependencies = {
		"glepnir/lspsaga.nvim",
		 "folke/trouble.nvim",
		 "j-hui/fidget.nvim",
		"saghen/blink.cmp" 
	},
    config = function()
	  -- local capabilities = vim.lsp.protocol.make_client_capabilities()
	  local capabilities = require("blink.cmp").get_lsp_capabilities()
	  local on_attach = function(client, bufnr)
        local opts = { noremap = true, silent = true, buffer = bufnr }

        vim.notify("LSP attached: " .. client.name, vim.log.levels.INFO)

        -- 开启 inlay hints
        -- if client.server_capabilities.inlayHintProvider then
        --   vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        -- end
      end
      vim.lsp.config["clangd"] = {
        cmd = {
			"clangd",
            "--pch-storage=memory",
			"--clang-tidy",
			"--header-insertion=never",
			"--all-scopes-completion",
			"--background-index",
			"--completion-style=detailed",
			"-j=16",
			"--experimental-modules-support",
			"--log=error",
			"--enable-config",
        },
         filetypes = { "c", "cpp", "objc", "objcpp", "cc" },
         root_markers = { ".clangd", "compile_commands.json", "CMakeLists.txt", ".git" },
         capabilities = capabilities,
		on_attach = on_attach,
      }
      vim.lsp.enable("clangd")
      
      -- =================== CMake ===================
      vim.lsp.config["cmake"] = {
        cmd = { "cmake-language-server" },
        filetypes = { "cmake" },
        root_markers = { "CMakePresets.json", "CTestConfig.cmake", ".git", "build", "cmake" },
        init_options = {
          buildDirectory = "build",
        },
        capabilities = capabilities,
        on_attach = on_attach,
      }
      vim.lsp.enable("cmake")
	
	 vim.lsp.config["pyright"] = {
        cmd = { "pyright-langserver", "--stdio" },
        root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
        capabilities = capabilities,
        on_attach = on_attach,
        -- settings = {
        --   python = {
        --     pythonPath = "/home/zzf/miniconda3/envs/dl-env/bin/python",
        --     analysis = {
        --       typeCheckingMode = "basic",
        --       autoSearchPaths = true,
        --       diagnosticMode = "workspace",
        --       useLibraryCodeForTypes = true,
        --       reportAttributeAccessIssue = "none",
        --     },
        --   },
        -- },
      }
      vim.lsp.enable("pyright")
      
      vim.lsp.config["lua_ls"] = {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = { ".git", "lua" },
        capabilities = capabilities,
        on_attach = on_attach,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = {
                vim.fn.stdpath("config"),
                vim.fn.stdpath("data") .. "/lazy",
                vim.api.nvim_get_runtime_file("", true),
              },
              checkThirdParty = false,
            },
            telemetry = { enable = false },
          },
        },
      }
    vim.lsp.enable("lua_ls")
	
	vim.lsp.config["bashls"] = {
        cmd = { "bash-language-server", "start" },
        filetypes = { "sh", "bash", "make", "zsh" },
        root_markers = { ".git", ".bashrc", ".zshrc", "Makefile", "Dockerfile" },
        capabilities = capabilities,
        on_attach = on_attach,
      }
    vim.lsp.enable("bashls")
    
    require("lspsaga").setup({
        ui = { border = "rounded" },
        symbol_in_winbar = { enable = true },
        lightbulb = { enable = false, virtual_text = false },
    })
    
     -- =================== trouble ===================
      require("trouble").setup({
        win = { position = "bottom", height = 0.3 },
        icons = {
          error = "",
          warning = "",
          hint = "",
          information = "",
        },
        mode = "workspace_diagnostics",
        fold_open = "",
        fold_closed = "",
        action_keys = {
          close = "q",
          jump = { "<cr>", "<tab>" },
          refresh = "r",
        },
        use_diagnostic_signs = true,
      })
    
    end,
  }
}