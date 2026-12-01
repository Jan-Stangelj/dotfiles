vim.g.mapleader = " "

-- Quickly get to file explorer, save the file or both
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.keymap.set("n", "<leader>w", vim.cmd.write)
