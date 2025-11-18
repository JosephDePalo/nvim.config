return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		win = {
			-- Add a border to the window
			border = "rounded",
			-- Optional: Add a title to the window
			title = true,
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
