return  {
    "akinsho/bufferline.nvim",
    version = "v4.*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    priority = 1000,
    opts = {
    options = {
      get_element_icon = function(buf)
        -- 延迟 require，确保在 nvim-web-devicons 加载完毕后再调用
        local devicons = require("nvim-web-devicons")
        return devicons.get_icon(buf.name, buf.extension, { default = true })
		  end,
		  mode = "tabs", 
		  numbers = "ordinal",
		  close_command = "bdelete! %d",       
		  right_mouse_command = "bdelete! %d", 
		  left_mouse_command = "buffer %d",    
		  middle_mouse_command = nil,          
		  indicator = { icon = '▎' },
		  buffer_close_icon = '󰅖',
		  modified_icon = '●',
		  close_icon = '󰅖',
		  left_trunc_marker = '󰋘',
		  right_trunc_marker = '󰋙',
		  name_formatter = function(buf)  
			if buf.name:match('%.md') then
			  return vim.fn.fnamemodify(buf.name, ':t:r')
			end
		  end,
		  max_name_length = 18,
		  max_prefix_length = 15, 
		  tab_size = 18,
		  diagnostics = "nvim_lsp",
		  diagnostics_update_in_insert = false,
		  diagnostics_indicator = function(count, level, diagnostics_dict, context)
			return "("..count..")"
		  end,
		  custom_filter = function(buf_number, buf_numbers)
			if vim.bo[buf_number].filetype ~= "" then
			  return true
			end
			if vim.fn.bufname(buf_number) ~= "" then
			  return true
			end
			if vim.fn.getcwd() == "" and vim.bo[buf_number].filetype ~= "wiki" then
			  return true
			end
			if buf_numbers and buf_numbers[1] ~= buf_number then
			  return true
			end
		  end,
		  offsets = {{filetype = "NvimTree", text = "File Explorer", text_align = "center" }},
		  color_icons = true, 
		  show_buffer_icons = true, 
		  show_buffer_close_icons = true,
		  show_close_icon = true,
		  show_tab_indicators = true,
		  persist_buffer_sort = true, 
		  separator_style = "slant",
		  enforce_regular_tabs = false,
		  always_show_bufferline = false,
		  sort_by = 'id',
	}
  }
}