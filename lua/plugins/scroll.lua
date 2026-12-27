-- Animated on a timer, so keys stay responsive (the old sleep-per-line loop froze nvim).
-- Slow enough to read along: raise duration_multiplier to slow every scroll down.
return {
	"karb94/neoscroll.nvim",
	keys = {
		{ "<C-d>", function() require("neoscroll").ctrl_d({ duration = 300 }) end, mode = { "n", "v" }, desc = "Scroll half page down" },
		{ "<C-u>", function() require("neoscroll").ctrl_u({ duration = 300 }) end, mode = { "n", "v" }, desc = "Scroll half page up" },
		{ "<C-f>", function() require("neoscroll").ctrl_f({ duration = 500 }) end, mode = { "n", "v" }, desc = "Scroll page down" },
		{ "<C-b>", function() require("neoscroll").ctrl_b({ duration = 500 }) end, mode = { "n", "v" }, desc = "Scroll page up" },
	},
	opts = {
		mappings = {},
		easing = "sine",
		duration_multiplier = 1.0,
	},
}
