# .nvim

My Neovim config: lazy.nvim, coc.nvim for LSP and completion, Telescope, fugitive and octo.nvim
for Git and GitHub, and avante.nvim running Claude Code as an in-editor AI chat.

## Requirements

- Neovim 0.11+ (the AI chat needs 0.12+; tested on 0.13)
- `git` and [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`): `:find`, `:grep` and Telescope use it
- Node.js: coc.nvim and its extensions
- `make` and a C compiler: telescope-fzf-native
- [`gh`](https://cli.github.com/), logged in: octo.nvim
- A Nerd Font (optional, for icons)
- For the AI chat: [Claude Code](https://claude.com/claude-code), logged in, and its ACP adapter:
  `npm i -g @agentclientprotocol/claude-agent-acp`

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.bak   # keep an existing config
git clone https://github.com/latt3y/.nvim.git ~/.config/nvim
nvim
```

On first start lazy.nvim installs itself and the plugins, and coc.nvim installs its extensions.
Plugin versions are pinned in `lazy-lock.json` (`:Lazy restore` goes back to them).

avante.nvim is pinned to `v0.5.0`. Its build step downloads the prebuilt release libraries and,
on macOS, relinks them against the system `libiconv` (`otool`, `install_name_tool`, `codesign`).
That step is written for macOS.

## Layout

```
init.lua                  leader keys, lazy.nvim bootstrap
coc-settings.json         coc and intelephense settings
lua/config/options.lua    options, netrw, :grep
lua/config/autocmds.lua   comment colour, yank highlight, short buffer names
lua/config/finder.lua     :find through rg with fuzzy matching
lua/config/keymaps.lua    general keymaps
lua/plugins/              one file per area: ai, colorscheme, editor, fzf, lsp, octo, scroll, term
```

## Plugins

| Area | Plugin |
|---|---|
| LSP, completion | [coc.nvim](https://github.com/neoclide/coc.nvim): json, tsserver, html, pyright, intelephense, go, lua |
| Fuzzy finder | [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) + fzf-native |
| Git | [vim-fugitive](https://github.com/tpope/vim-fugitive) |
| GitHub PRs, reviews, issues | [octo.nvim](https://github.com/pwntester/octo.nvim) |
| Terminal | [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) |
| Smooth scrolling | [neoscroll.nvim](https://github.com/karb94/neoscroll.nvim) |
| Colours | [zenbones.nvim](https://github.com/zenbones-theme/zenbones.nvim) (`zenwritten`) |
| Markdown | [vim-markdown](https://github.com/preservim/vim-markdown) |
| AI chat | [avante.nvim](https://github.com/yetone/avante.nvim) with Claude Code over ACP |

## Keybindings

Leader is `Space`. Local leader is `\`, so octo.nvim's buffer-local maps don't shadow leader maps.

### Files and search

| Key | Action |
|---|---|
| `<leader>ff` | Find files (skips `node_modules`, `vendor`, build output, `.git`) |
| `<leader>fg` | Git files |
| `<leader>fo` | Recent files |
| `<leader>fp` | Buffers |
| `<leader>fs` | Live grep |
| `<leader>fw` | Grep the word under the cursor |
| `<leader>fr` | Resume the last picker |
| `<leader>fh` | Help tags |
| `<leader>en` | Edit this config |
| `<C-j>` / `<C-k>` | Next / previous entry (in a Telescope prompt) |

### Editing, buffers and windows

| Key | Action |
|---|---|
| `<leader>bs` | Switch buffer (`:buffer `) |
| `<leader>pv` | File explorer (netrw) |
| `<leader>nr` | Refresh netrw (frees `<C-l>` for the AI chat) |
| `<leader>sp` | Substitute in file (`:%s/`) |
| `<leader><leader>` | Source the current file |
| `<leader>x` / `<leader>qq` | Write and quit / quit |
| `<leader>wl` / `<leader>wb` | Split right / below |
| `<leader>wo` / `<leader>wq` / `<leader>w=` | Only this window / close window / equalize |
| `<leader>h` `j` `k` `l` | Move to the window left / below / above / right |
| `J` / `K` (visual) | Move the selected lines down / up |
| `p` (visual) | Paste over the selection without yanking it |
| `<C-d>` / `<C-u>` | Half page down / up, animated |
| `<C-f>` / `<C-b>` | Page down / up with the cursor on the middle line, or scroll an open hover float |

The arrow keys are disabled in normal mode and print a reminder to use `h` `j` `k` `l`.

### LSP (coc.nvim)

| Key | Action |
|---|---|
| `gd` / `gy` / `gi` / `gr` | Definition / type definition / implementation / references |
| `K` | Hover documentation |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action (cursor, or selection in visual mode) |
| `<leader>cf` | Format file (or selection in visual mode) |
| `<leader>cd` / `<leader>co` / `<leader>cs` | Diagnostics / outline / workspace symbols |
| `<Tab>` / `<S-Tab>` | Next / previous completion item (insert mode) |
| `<CR>` / `<C-Space>` | Confirm completion / open completion (insert mode) |

### Git and GitHub

| Key | Action |
|---|---|
| `<leader>gs` / `<leader>gb` / `<leader>gd` | Git status / blame / diff the file (fugitive) |
| `<leader>oo` | Octo actions |
| `<leader>op` / `<leader>oc` | PR list / create a PR for the branch |
| `<leader>or` / `<leader>oR` | Start a review / resume a pending review |
| `<leader>oi` / `<leader>on` / `<leader>os` | Issues / notifications / search GitHub |
| `<C-g>m` | Merge the highlighted PR in the PR picker (replaces the instant `<C-r>`) |

Reviews use the files on disk (`use_local_fs`), so coc's `gd`/`gr`/`K` work in them when the PR
branch is checked out. PRs merge with squash by default.

### Terminal

| Key | Action |
|---|---|
| `<C-j>` | Toggle a vertical terminal |
| `<Esc>` / `<C-h>` | Normal mode / move to the left window (in the terminal) |

### AI (avante.nvim + Claude Code)

| Key | Action |
|---|---|
| `<C-l>` / `<leader>aa` | Open the chat (with the selection in visual mode) |
| `<leader>an` | New chat |
| `<C-k>` | Edit the current line or selection |
| `<leader>ae` | Edit the selection |
| `<leader>at` | Toggle the sidebar |
| `<leader>ah` | avante's saved chats for this project |
| `<leader>ao` | Open a Claude Code session for this project, including ones started in the terminal |
| `<leader>am` / `<leader>aM` | Claude Code permission mode / model for the session |

The chat runs Claude Code through the ACP adapter, so it uses your Claude Code login, settings and
sessions, and needs no API key. A new session starts in your Claude Code default permission mode
(`auto` unless `permissions.defaultMode` says otherwise), so edits can apply without asking:
switch with `<leader>am`. Don't continue the same session in the terminal and in Neovim at once.

With Claude Code, `<C-k>` and `<leader>ae` open the chat with the selection and Claude Code edits
the file: avante v0.5.0's inline edit drops the selected code when it talks to an ACP agent. To use
the Anthropic API instead (inline edit included), store a key in the macOS Keychain and switch:

```sh
security add-generic-password -a "$USER" -s anthropic-api-key -w
```

```vim
:AvanteSwitchProvider claude
```

Claude Code reads the project's `CLAUDE.md` as usual. With the API provider, avante adds the project's
`AGENTS.md` to its prompt instead.
