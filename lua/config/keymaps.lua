local map = vim.keymap.set

-- Telescope loads on the first picker instead of at startup.
local function picker(name, opts)
	return function()
		require("telescope.builtin")[name](vim.deepcopy(opts))
	end
end

map("n", "<leader>ff", picker("find_files", {
	no_ignore = true,
	hidden = true,
	find_command = {
		"rg",
		"--files",
		"--color", "never",
		-- Use '**/*' to completely block the folder and all its subdirectories:
		"--glob", "!**/node_modules/**/*",
		"--glob", "!**/vendor/**/*",
		"--glob", "!**/.git/**/*",
		"--glob", "!**/.next/**/*",
		"--glob", "!**/build/**/*",
		"--glob", "!**/dist/**/*",
		"--glob", "!**/__pycache__/**/*",
		"--glob", "!**/.venv/**/*",
		"--glob", "!**/.gradle/**/*",
		"--glob", "!**/target/**/*",
		-- Laravel's compiled views/cache/sessions: over half the list otherwise.
		"--glob", "!**/storage/framework/**/*",
		-- no_ignore skips .gitignore, so block git worktrees explicitly
		-- (otherwise every project file shows up once per worktree).
		"--glob", "!**/.claude/worktrees/**/*",
	},
}), { desc = "Find all files" })
map("n", "<leader>fg", picker("git_files"), { desc = "Git files" })
map("n", "<leader>fo", picker("oldfiles"), { desc = "Recent files" })
map("n", "<leader>fp", picker("buffers"), { desc = "Buffers" })
map("n", "<leader>fs", picker("live_grep"), { desc = "Live grep" })
map("n", "<leader>fw", picker("grep_string"), { desc = "Grep word under cursor" })
map("n", "<leader>fr", picker("resume"), { desc = "Resume last picker" })
map("n", "<leader>fh", picker("help_tags"), { desc = "Help" })
map("n", "<leader>en", picker("find_files", { cwd = vim.fn.stdpath("config") }), { desc = "Edit nvim config" })

map("n", "<leader>bs", ":buffer ", { desc = "Switch buffer" })
map("n", "<leader>pv", "<cmd>Ex<CR>", { desc = "Netrw" })
-- Netrw takes <C-l> for refresh only while nothing else maps to it; this frees <C-l> for the AI chat.
map("n", "<leader>nr", "<Plug>NetrwRefresh", { desc = "Netrw refresh" })
map("n", "<leader>x", "<cmd>wq<CR>", { desc = "Write and quit" })
map("n", "<leader>qq", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>sp", ":%s/", { desc = "Substitute in file" })
map("n", "<leader><leader>", "<cmd>source %<CR>", { desc = "Source file" })
-- Visual P replaces the selection without yanking it (and works at end of line).
map("x", "p", "P")

map("n", "<leader>wl", "<C-w>v", { desc = "Split right" })
map("n", "<leader>wb", "<C-w>s", { desc = "Split below" })
map("n", "<leader>wo", "<C-w>o", { desc = "Only this window" })
map("n", "<leader>wq", "<C-w>q", { desc = "Close window" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize windows" })

map("n", "<leader>l", "<C-w>l")
map("n", "<leader>h", "<C-w>h")
map("n", "<leader>k", "<C-w>k")
map("n", "<leader>j", "<C-w>j")

map("x", "J", ":m '>+1<CR>gv=gv", { silent = true })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true })

map("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })
map("n", "<leader>gb", "<cmd>Git blame<CR>", { desc = "Git blame" })
map("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff file" })

map("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
map("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
map("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
map("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')
