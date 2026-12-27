return {
	"pwntester/octo.nvim",
	cmd = "Octo",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>oo", "<cmd>Octo<CR>", desc = "Octo actions" },
		{ "<leader>op", "<cmd>Octo pr list<CR>", desc = "PR list" },
		{ "<leader>oc", "<cmd>Octo pr create<CR>", desc = "Create PR for branch" },
		{ "<leader>or", "<cmd>Octo review start<CR>", desc = "Start review" },
		{ "<leader>oR", "<cmd>Octo review resume<CR>", desc = "Resume pending review" },
		{ "<leader>oi", "<cmd>Octo issue list<CR>", desc = "Issue list" },
		{ "<leader>on", "<cmd>Octo notification list<CR>", desc = "Notifications" },
		{
			"<leader>os",
			function()
				require("octo.utils").create_base_search_command({ include_current_repo = true })
			end,
			desc = "Search GitHub",
		},
	},
	opts = {
		picker = "telescope",
		enable_builtin = true,
		-- Right side of a review is the real file on disk, so coc works there
		-- (gd/gr/K into the rest of the codebase). Needs the PR branch checked out.
		use_local_fs = true,
		default_merge_method = "squash",
		picker_config = {
			mappings = {
				-- Default <C-r> merges the highlighted PR instantly, no confirm.
				merge_pr = { lhs = "<C-g>m", desc = "merge pull request" },
			},
		},
	},
}
