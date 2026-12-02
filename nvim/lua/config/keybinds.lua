vim.g.mapleader = " "

-- Saving and exiting
vim.keymap.set("n", "<leader>q", vim.cmd.q)
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)
vim.keymap.set("n", "<leader>w", vim.cmd.write)

-- Terminal acess
vim.keymap.set("n", "<leader>t", function() vim.cmd.terminal(); vim.cmd("startinsert") end)

-- Quickly open LSP errors/docs
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
vim.keymap.set("n", "<leader>k", vim.lsp.buf.hover)

-- Format file according to the LSP
vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end)
