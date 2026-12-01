-- Update treesitter via TSUpdate
vim.api.nvim_create_autocmd("PackChanged", { callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
	if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
	vim.cmd("TSUpdate")
    end
end })

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })
require("nvim-treesitter").install {
    "lua",
    "c",
    "cpp",
    "cmake",
    "glsl",
}

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "lua", "c", "cpp", "cmake", "glsl", },
    callback = function() vim.treesitter.start() end,
})
