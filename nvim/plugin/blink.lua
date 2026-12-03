vim.pack.add({
  "https://github.com/saghen/blink.lib",
  "https://github.com/saghen/blink.cmp",
  "https://github.com/rafamadriz/friendly-snippets",
})

require("blink.cmp").build():pwait()

require("blink.cmp").setup({
  keymap = { preset = "default" },

  completion = {
    documentation = { auto_show = false },
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },

  signature = { enabled = true },
})
