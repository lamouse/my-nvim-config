
local opts = {noremap = true, silent = true}
vim.keymap.set('n', "<leader>s", ":Outline<CR>", opts)
vim.keymap.set('n', "<leader>t", ":Neotree toggle<CR>", opts)
vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, { buffer = bufnr, desc = 'LSP Code Action' })
vim.keymap.set("n", "<leader>u", ":Undotree<CR>", { desc = "Toggle native undotree timeline" })
vim.keymap.set("n", "<leader>re","<cmd>restart<cr>", {desc = "restart Neovim (:restart)"});
