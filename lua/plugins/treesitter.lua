return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
		require("nvim-treesitter").setup({
		  ensure_installed = { "c", "cpp", "cmake", "lua", "rust", "glsl", "c_sharp" },

		  sync_install = true,
		  ignore_install = {},

		  highlight = {
			enable = true, -- `false` will disable the whole extension
			disable = {},
			additional_vim_regex_highlighting = false,
		  },
		  
		  indent = {
			enable = true,
		  },
		})
	  end
}