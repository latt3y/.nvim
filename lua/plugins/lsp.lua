return {
	{
		"neoclide/coc.nvim",
		branch = "release",
		lazy = false,
		init = function()
			vim.g.coc_global_extensions = {
				"coc-json",
				"coc-tsserver",
				"coc-html",
				"coc-pyright",
				"@yaegassy/coc-intelephense",
				"coc-go",
				"coc-lua",
			}
		end,
		config = function()
			local map = vim.keymap.set

			-- Neovim 0.11's grn/grr/gri/gra/grt target the built-in LSP client, which is
			-- unused here, and turn coc's `gr` into a prefix that waits 'timeoutlen'.
			for _, lhs in ipairs({ "grn", "grr", "gri", "gra", "grt" }) do
				for _, mode in ipairs({ "n", "x" }) do
					pcall(vim.keymap.del, mode, lhs)
				end
			end

			function _G.check_back_space()
				local col = vim.fn.col(".") - 1
				return col == 0 or vim.fn.getline("."):sub(col, col):match("%s") ~= nil
			end

			local expr = { silent = true, expr = true, replace_keycodes = false }
			map("i", "<Tab>", 'coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<Tab>" : coc#refresh()', expr)
			map("i", "<S-Tab>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], expr)
			map("i", "<CR>", [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<C-r>=coc#on_enter()\<CR>"]], expr)
			map("i", "<C-Space>", "coc#refresh()", { silent = true, expr = true })

			map("n", "gd", "<Plug>(coc-definition)", { silent = true, desc = "Definition" })
			map("n", "gy", "<Plug>(coc-type-definition)", { silent = true, desc = "Type definition" })
			map("n", "gi", "<Plug>(coc-implementation)", { silent = true, desc = "Implementation" })
			map("n", "gr", "<Plug>(coc-references)", { silent = true, desc = "References" })
			map("n", "[d", "<Plug>(coc-diagnostic-prev)", { silent = true, desc = "Previous diagnostic" })
			map("n", "]d", "<Plug>(coc-diagnostic-next)", { silent = true, desc = "Next diagnostic" })
			map("n", "<leader>rn", "<Plug>(coc-rename)", { silent = true, desc = "Rename symbol" })
			map("n", "<leader>ca", "<Plug>(coc-codeaction-cursor)", { silent = true, desc = "Code action" })
			map("x", "<leader>ca", "<Plug>(coc-codeaction-selected)", { silent = true, desc = "Code action" })
			map("n", "<leader>cf", "<Plug>(coc-format)", { silent = true, desc = "Format file" })
			map("x", "<leader>cf", "<Plug>(coc-format-selected)", { silent = true, desc = "Format selection" })
			map("n", "<leader>cd", "<cmd>CocList diagnostics<CR>", { silent = true, desc = "Diagnostics" })
			map("n", "<leader>co", "<cmd>CocList outline<CR>", { silent = true, desc = "Outline" })
			map("n", "<leader>cs", "<cmd>CocList -I symbols<CR>", { silent = true, desc = "Workspace symbols" })

			-- Page through hover/signature floats when one is open, else page + recenter.
			local scroll = { silent = true, nowait = true, expr = true }
			map("n", "<C-f>", 'coc#float#has_scroll() ? coc#float#scroll(1) : "<C-f>M"', scroll)
			map("n", "<C-b>", 'coc#float#has_scroll() ? coc#float#scroll(0) : "<C-b>M"', scroll)

			map("n", "K", function()
				local cw = vim.fn.expand("<cword>")
				if vim.fn.index({ "vim", "help" }, vim.bo.filetype) >= 0 then
					vim.cmd("h " .. cw)
				elseif vim.fn["coc#rpc#ready"]() == 1 then
					vim.fn.CocActionAsync("doHover")
				else
					vim.cmd("!" .. vim.o.keywordprg .. " " .. cw)
				end
			end, { silent = true, desc = "Hover" })
		end,
	},
}
