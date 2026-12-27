return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ "<C-j>", desc = "Toggle terminal" },
		},
		opts = {
			size = 80,
			open_mapping = [[<C-j>]],
			hide_numbers = true,
			close_on_exit = true,
			direction = "vertical",
			insert_mappings = true,
			terminal_mappings = true,
		},
		config = function(_, opts)
			require("toggleterm").setup(opts)

			vim.api.nvim_create_autocmd("TermOpen", {
				group = vim.api.nvim_create_augroup("user_terminal_keymaps", { clear = true }),
				pattern = "term://*",
				callback = function(args)
					local o = { buffer = args.buf }
					vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], o)
					vim.keymap.set("t", "<C-h>", "<Cmd>wincmd h<CR>", o)
				end,
			})
		end,
	},
}
