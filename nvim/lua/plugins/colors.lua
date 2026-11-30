local function enableTransparency()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end

return {
    {
	"shaunsingh/nord.nvim",
	config = function()
	    vim.cmd.colorscheme "nord"
	    enableTransparency()
	end
    },
    {
	"nvim-lualine/lualine.nvim",
	dependencies = {
	    "nvim-tree/nvim-web-devicons"
	},
	opts = {
	    theme = "nord"
	}
    },
}
