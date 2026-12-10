
require("vim._core.ui2").enable({
    enable = true
})

vim.g.mapleader  = "'"
vim.g.maplocalleader = ""

require "user.keymaps"
require "user.plugins"

require "user.neovide"
require "user.autocmds"
require "user.cmp"

require "myself.options"
require "myself.buildsystem"
require "myself.filetype"
-- ui
require "user.ui"

vim.cmd [[colorscheme gruvbox]]
