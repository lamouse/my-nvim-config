return {
  {
    "willothy/nvim-cokeline",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "stevearc/resession.nvim",
    },
    config = function()
      local hlgroups = require("cokeline.hlgroups")

      require("cokeline").setup({
        show_if_buffers_are_at_least = 1,

        buffers = {
          filter_valid = false,
          filter_visible = false,
          focus_on_delete = "prev",
          new_buffers_position = "last",
          delete_on_right_click = true,
        },

        mappings = {
          cycle_prev_next = true,
          disable_mouse = false,
        },

        history = {
          enabled = true,
          size = 2,
        },

        rendering = {
          max_buffer_width = 999,
        },

        pick = {
          use_filename = true,
          letters = "asdfjkl;ghnmxcvbziowerutyqpASDFJKLGHNMXCVBZIOWERTYQP",
        },

        default_hl = {
          fg = function(buffer)
            return buffer.is_focused
                and hlgroups.get_hl_attr("ColorColumn", "bg")
              or hlgroups.get_hl_attr("Normal", "fg")
          end,

          bg = function(buffer)
            return buffer.is_focused
                and hlgroups.get_hl_attr("Normal", "fg")
              or hlgroups.get_hl_attr("ColorColumn", "bg")
          end,

          sp = nil,
          bold = nil,
          italic = nil,
          underline = nil,
          undercurl = nil,
          strikethrough = nil,
        },

        fill_hl = "TabLineFill",

        components = {
          {
            text = function(buffer)
              local icon = buffer.devicon and buffer.devicon.icon
              return icon and (" " .. icon) or ""
            end,
            fg = function(buffer)
              return buffer.devicon and buffer.devicon.color
                or hlgroups.get_hl_attr("Normal", "fg")
            end,
          },
          {
            text = function(buffer)
              return buffer.unique_prefix
            end,
            fg = function()
              return hlgroups.get_hl_attr("Comment", "fg")
            end,
            italic = true,
          },
          {
            text = function(buffer)
              return buffer.filename .. " "
            end,
            underline = function(buffer)
              return buffer.is_hovered and not buffer.is_focused
            end,
          },
          {
            text = "",
            on_click = function(_, _, _, _, buffer)
              buffer:delete()
            end,
          },
          {
            text = " ",
          },
        },

        rhs = {},

        tabs = {
          placement = "left",
          components = {},
        },

        sidebar = {
          filetype = { "NvimTree", "neo-tree", "SidebarNvim" },
          components = {},
        },
      })
    end,
  },
}