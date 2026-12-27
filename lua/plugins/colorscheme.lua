return {
	"zenbones-theme/zenbones.nvim",
	lazy = false,
	priority = 1000,
	init = function()
		-- Pre-built palette: skips lush recompiling the theme on every start.
		vim.g.zenwritten_compat = 1
	end,
	config = function()
		vim.cmd.colorscheme("zenwritten")
	end,
}
