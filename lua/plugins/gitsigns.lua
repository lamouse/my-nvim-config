return {
  "lewis6991/gitsigns.nvim",
  -- 懒加载：在读取或新建文件时触发，不拖慢启动速度
  event = { "BufReadPre", "BufNewFile" },
  
  -- 使用 opts 传递配置，lazy.nvim 会自动调用 setup(opts)
  opts = {
    signs = {
      add          = { text = '│' },
      change       = { text = '│' },
      delete       = { text = '_' },
      topdelete    = { text = '‾' },
      changedelete = { text = '~' },
      untracked    = { text = '┆' },
    },
    
    signcolumn = true,
    numhl      = false,
    linehl     = false,
    word_diff  = false,
    
    watch_gitdir = {
      follow_files = true
    },
    
    attach_to_untracked = true,
    current_line_blame = false,
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
      delay = 1000,
      ignore_whitespace = false,
    },
    current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
    
    sign_priority = 6,
    update_debounce = 100,
    max_file_length = 40000,
    
    preview_config = {
      border = 'single',
      style = 'minimal',
      relative = 'cursor',
      row = 0,
      col = 1
    },
  },
}