-- Pinned to a release: avante's native libs come prebuilt only for release tags (no cargo here),
-- and master's Lua expects a newer lib. To upgrade, change the tag and run :Lazy build avante.nvim.
-- Needs Neovim 0.12+: on older versions avante's own check runs :quit, so it stays off there.

-- v0.5.0 sends an ACP agent (Claude Code) an inline-edit request without the selected code, then
-- replaces the selection with the empty answer. On an ACP provider the edit keys ask in the chat
-- instead, which does send the selection.
local function on_acp()
	local Config = require("avante.config")
	return Config.acp_providers[Config.provider] ~= nil
end

return {
	{
		"yetone/avante.nvim",
		tag = "v0.5.0",
		cond = vim.fn.has("nvim-0.12") == 1,
		build = function(plugin)
			local function run(cmd)
				local result = vim.system(cmd, { cwd = plugin.dir, text = true }):wait()
				assert(result.code == 0, result.stderr)
				return result.stdout
			end
			run({ "bash", "build.sh", dofile(plugin.dir .. "/lua/avante/version.lua") })
			-- The macOS release libs link libiconv from the CI's Nix store (missing here): use the system one.
			for _, lib in ipairs(vim.fn.glob(plugin.dir .. "/lua/*.so", false, true)) do
				local nix = run({ "otool", "-L", lib }):match("(/nix/store/%S+/libiconv%.2%.dylib)")
				if nix then
					run({ "install_name_tool", "-change", nix, "/usr/lib/libiconv.2.dylib", lib })
					run({ "codesign", "--force", "-s", "-", lib })
				end
			end
		end,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			{ "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
			"nvim-telescope/telescope.nvim",
			"nvim-tree/nvim-web-devicons",
			{
				"MeanderingProgrammer/render-markdown.nvim",
				ft = { "Avante" },
				opts = { file_types = { "Avante" } },
			},
		},
		cmd = { "Avante", "AvanteAsk", "AvanteChat", "AvanteChatNew", "AvanteEdit", "AvanteModels", "AvanteSwitchProvider", "AvanteBuild" },
		keys = {
			{ "<C-l>", "<Plug>(AvanteAsk)", mode = { "n", "v" }, remap = true, desc = "AI chat (Cursor Cmd+L)" },
			{
				"<C-k>",
				function() return on_acp() and "V<Plug>(AvanteAsk)" or "V<Plug>(AvanteEdit)" end,
				mode = "n", expr = true, remap = true, desc = "AI edit line (Cursor Cmd+K)",
			},
			{
				"<C-k>",
				function() return on_acp() and "<Plug>(AvanteAsk)" or "<Plug>(AvanteEdit)" end,
				mode = "v", expr = true, remap = true, desc = "AI edit selection (Cursor Cmd+K)",
			},
			{ "<leader>aa", "<Plug>(AvanteAsk)", mode = { "n", "v" }, remap = true, desc = "AI chat" },
			{ "<leader>an", "<Plug>(AvanteAskNew)", mode = { "n", "v" }, remap = true, desc = "AI new chat" },
			{
				"<leader>ae",
				function() return on_acp() and "<Plug>(AvanteAsk)" or "<Plug>(AvanteEdit)" end,
				mode = "v", expr = true, remap = true, desc = "AI edit selection",
			},
			{ "<leader>at", "<Plug>(AvanteToggle)", remap = true, desc = "AI toggle sidebar" },
			{ "<leader>ah", "<Plug>(AvanteSelectHistory)", remap = true, desc = "AI chat history" },
			{
				"<leader>ao",
				-- Scheduled: avante's setup creates the sidebar in a vim.schedule, and the session picker
				-- quits silently when the sidebar appears after it starts (always, when this key loads avante).
				function() vim.schedule(function() vim.cmd("Avante acp sessions") end) end,
				desc = "AI open a Claude Code session (CLI ones too)",
			},
		},
		-- v0.5.0 ignores opts.instructions_file (a plain field on its config module shadows it).
		config = function(_, opts)
			require("avante").setup(opts)
			require("avante.config").instructions_file = "AGENTS.md"
		end,
		opts = {
			-- Claude Code over ACP (npm i -g @agentclientprotocol/claude-agent-acp): your Claude Code login,
			-- settings and sessions. The API provider stays available: :AvanteSwitchProvider claude
			provider = "claude-code",
			mode = "agentic",
			acp_providers = {
				["claude-code"] = {
					env = {
						-- The adapter reads CLAUDE_CODE_EXECUTABLE, not avante's ACP_PATH_TO_CLAUDE_CODE_EXECUTABLE.
						CLAUDE_CODE_EXECUTABLE = vim.fn.exepath("claude"),
						-- avante's default asks for bypassPermissions; the current adapter ignores it, older ones don't.
						ACP_PERMISSION_MODE = "default",
					},
				},
			},
			providers = {
				claude = {
					model = "claude-opus-5-5",
					api_key_name = "cmd:security find-generic-password -s anthropic-api-key -w",
				},
			},
			behaviour = {
				auto_suggestions = false,
				auto_apply_diff_after_generation = false,
				allow_access_to_git_ignored_files = false,
				auto_approve_tool_permissions = {
					"view", "ls", "glob", "grep", "get_diagnostics", "think",
					"read_todos", "write_todos", "read_file_toplevel_symbols", "read_definitions",
					"git_diff", "attempt_completion",
				},
				confirmation_ui_style = "inline_buttons",
			},
			selector = { provider = "telescope" },
			input = { provider = "native" },
			windows = {
				position = "right",
				width = 40,
				ask = { start_insert = true },
				edit = { start_insert = true },
			},
		},
	},
}
