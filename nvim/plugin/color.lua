-- Color scheme
vim.pack.add({ "https://github.com/shaunsingh/nord.nvim" })
vim.cmd.colorscheme "nord"
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

-- Better bottom bar
vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim'
})
require("lualine").setup {
    options = { theme = "nord" },
}
