return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    
    config = function()
	require("nvim-treesitter").install {
	    "lua",
	    "c",
	    "cpp",
	    "cmake",
	    "glsl",
	}

	vim.api.nvim_create_autocmd("FileType", {
	    pattern = { "lua", "c", "cpp", "cmake", "glsl",  },
	    callback = function() vim.treesitter.start() end,
	})
    end
}
