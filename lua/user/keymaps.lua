
local opts = {noremap = true, silent = true}
vim.keymap.set('n', "<leader>s", ":Outline<CR>", opts)
vim.keymap.set('n', "<leader>t", ":Neotree toggle<CR>", opts)
vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, { buffer = bufnr, desc = 'LSP Code Action' })
vim.keymap.set("n", "<leader>u", ":Undotree<CR>", { desc = "Toggle native undotree timeline" })
vim.keymap.set("n", "<leader>re","<cmd>restart<cr>", {desc = "restart Neovim (:restart)"});

local map = vim.api.nvim_set_keymap

map("n", "<S-Tab>", "<Plug>(cokeline-focus-prev)", { silent = true })
map("n", "<Tab>", "<Plug>(cokeline-focus-next)", { silent = true })
map("n", "<Leader>p", "<Plug>(cokeline-switch-prev)", { silent = true })
map("n", "<Leader>n", "<Plug>(cokeline-switch-next)", { silent = true })

for i = 1, 9 do
  map(
    "n",
    ("<F%s>"):format(i),
    ("<Plug>(cokeline-focus-%s)"):format(i),
    { silent = true }
  )
  map(
    "n",
    ("<Leader>%s"):format(i),
    ("<Plug>(cokeline-switch-%s)"):format(i),
    { silent = true }
  )
end
