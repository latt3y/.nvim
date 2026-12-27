local opt = vim.opt

vim.g.vim_launch_dir = vim.fn.getcwd()

-- Remote-plugin hosts that nothing here uses (coc.nvim runs its own node).
-- Skipping them avoids the provider warnings and speeds up startup a bit.
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0

local undodir = vim.fn.expand("~/.local/state/nvim/undo")

if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end
opt.undofile = true
opt.undodir = undodir
opt.guicursor = ""

opt.joinspaces = false
opt.signcolumn = "yes"
opt.autochdir = false
opt.foldmethod = "manual"
opt.ruler = true
opt.relativenumber = true
opt.number = true
opt.autoread = true
opt.langremap = false
opt.cursorline = false

opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smarttab = true
opt.autoindent = true
opt.breakindent = true
opt.wrap = false

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true

opt.termguicolors = true
opt.scrolloff = 10
opt.sidescroll = 1
opt.sidescrolloff = 2
opt.smoothscroll = true

opt.clipboard = "unnamedplus"
opt.timeoutlen = 300
opt.swapfile = false
opt.splitright = true
opt.showcmd = true
opt.startofline = false
opt.mouse = "a"
opt.showmode = false
opt.list = false
opt.confirm = true
opt.lazyredraw = true
opt.redrawtime = 1400
opt.updatetime = 300

opt.completeopt = "menuone,noinsert,noselect,preview"

opt.sessionoptions:remove("options")
opt.viewoptions:remove("options")
opt.shada:prepend("!")

opt.tags:remove("./tags")
opt.tags:remove("./tags;")
opt.tags:prepend("./tags;")

opt.listchars = { tab = "> ", trail = "-", extends = ">", precedes = "<", nbsp = "+" }

opt.wildmode = "list:full"
opt.wildignorecase = true
-- pum gives the completion popup; fuzzy covers :buffer and friends. It does
-- NOT apply to file-path completion, so :find does its own fuzzy matching
-- via matchfuzzy() -- see config/finder.lua.
opt.wildoptions = "pum,fuzzy"
opt.wildignore:append({ "*.exe", "*.dll", "*.pdb", "*.class", "*.o", "*.d" })
opt.wildignore:append({
	"*/.git/*",
	"*/node_modules/*",
	"*/dist/*",
	"*/build/*",
	"*/target/*",
	"*/vendor/*",
})

opt.laststatus = 2
opt.statusline = "BUFF: %n %f %h%w%m%r %= FT: %Y   %l,%c  %p%% "

-- netrw
vim.g.netrw_special_syntax = 1
vim.g.netrw_liststyle = 0
vim.g.netrw_keepdir = 1
vim.g.netrw_winsize = 17
vim.g.netrw_banner = 1
vim.g.netrw_localcopydircmd = "cp -r"

-- Native :grep -> quickfix. Neovim 0.11 defaults grepprg to `rg --vimgrep -uu`,
-- but -uu ignores .gitignore and would drag vendor/ and node_modules/ back in.
opt.grepprg = "rg --vimgrep --smart-case --hidden --glob !.git"
opt.grepformat = "%f:%l:%c:%m"
