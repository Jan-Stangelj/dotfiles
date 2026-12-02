vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})
vim.lsp.enable({ "lua_ls", "clangd", })
