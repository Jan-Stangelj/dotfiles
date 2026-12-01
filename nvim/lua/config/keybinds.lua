vim.g.mapleader = " "

-- Saving and exiting
vim.keymap.set("n", "<leader>q", vim.cmd.q)
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)
vim.keymap.set("n", "<leader>w", vim.cmd.write)

-- Terminal acess
vim.keymap.set("n", "<leader>t", function() vim.cmd.terminal(); vim.cmd("startinsert") end)

-- Quickly open LSP errors
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
