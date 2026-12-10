
require("vim._core.ui2").enable({
    enable = true,
    msg = {
        target = "cmd",
        pager = {height = 0.5},
        dialog = {height = 0.5},
        cmd = {height = 0.5},
        msg = {height = 0.5, timeout = 4500},
    },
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
