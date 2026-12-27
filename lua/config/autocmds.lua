-- Ported from ~/.vimrc

-- autocmd ColorScheme * highlight Comment guifg=#50C878
local comment_group = vim.api.nvim_create_augroup("vimrc_comment_color", { clear = true })

local function comment_color()
	vim.api.nvim_set_hl(0, "Comment", { fg = "#50C878" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = comment_group,
	pattern = "*",
	callback = comment_color,
})

-- The ColorScheme event only fires when a scheme is actually loaded. With no
-- colorscheme plugin installed, apply it once at startup as well.
comment_color()

-- Replaces machakann/vim-highlightedyank (built in since 0.5).
-- g:highlightedyank_highlight_duration = 150
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("vimrc_highlight_yank", { clear = true }),
	callback = function()
		vim.hl.on_yank({ timeout = 150 })
	end,
})

-- Show file names relative to the cwd ("app/Models/Order.php") instead of
-- "/Users/.../my-project/app/Models/Order.php".
-- Files opened by absolute path (netrw <CR> with netrw_keepdir = 1, coc's
-- gd/gr jumps) keep the full path as their buffer name, which shows up in the
-- statusline, :ls and :buffer. Re-running :cd on the *same* directory makes
-- Neovim shorten every buffer name relative to the cwd. With noautocmd it
-- fires no DirChanged, and the cwd itself does not change.
vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("vimrc_relative_bufname", { clear = true }),
	callback = function(args)
		if vim.startswith(vim.fn.bufname(args.buf), vim.fn.getcwd() .. "/") then
			local cd = vim.fn.haslocaldir() == 1 and "lcd" or vim.fn.haslocaldir(-1) == 1 and "tcd" or "cd"
			vim.cmd("noautocmd silent " .. cd .. " .")
		end
	end,
})
