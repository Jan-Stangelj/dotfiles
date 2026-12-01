-- Git wrapper
vim.pack.add({ "https://github.com/tpope/vim-fugitive" })

-- Show hex colors
vim.pack.add({ "https://github.com/brenoprata10/nvim-highlight-colors" })
require("nvim-highlight-colors").setup({})

-- Auto pairs
vim.pack.add({ "https://github.com/nvim-mini/mini.pairs" })
require("mini.pairs").setup()
