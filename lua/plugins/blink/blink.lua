-- plugin collection, but currently only used for chartoggle feature
return {
	"saghen/blink.nvim",
	build = "cargo build --release", -- for delimiters
	-- all modules handle lazy loading internally
	lazy = false,
	opts = {
		chartoggle = { enabled = true },
		tree = { enabled = false },
	},
	config = function(_, opts)
		require("blink").setup(opts)

		-- chartoggle
		vim.keymap.set({ "n", "v" }, "<C-,>", function()
			require("blink.chartoggle").toggle_char_eol(";")
		end, { desc = "Toggle ; at eol" })
		vim.keymap.set({ "n", "v" }, ",", function()
			require("blink.chartoggle").toggle_char_eol(",")
		end, { desc = "Toggle , at eol" })
	end,
}
