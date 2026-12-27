vim.g.mapleader = " "
-- Not <Space>: Octo's ~70 buffer-local <localleader> maps (la, e, b, ...) would
-- shadow <leader>l, <leader>e*, <leader>b* and make them wait 'timeoutlen'.
vim.g.maplocalleader = "\\"

require("config.options")
require("config.autocmds")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", "https://github.com/folke/lazy.nvim.git", lazypath })
	if vim.v.shell_error ~= 0 then
		error("Failed to clone lazy.nvim:\n" .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ "folke/lazy.nvim", version = "*" },
		{ import = "plugins" },
	},
	defaults = { lazy = false },
	install = { colorscheme = { "zenwritten" } },
	-- No plugin needs luarocks; without this :checkhealth reports an error.
	rocks = { enabled = false },
	change_detection = { notify = false },
	performance = {
		rtp = {
			disabled_plugins = { "gzip", "rplugin", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
		},
	},
})

require("config.finder")
require("config.keymaps")
