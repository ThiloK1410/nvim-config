-- terminal for nvim-- terminal for nvim
return {
	"akinsho/toggleterm.nvim",

	opts = {
		size = 20,
	},

	keys = {
		{ "<C-t>", "<CMD>ToggleTerm<cr>", mode = { "n", "i", "v", "t" }, desc = "Open/Close terminal" },
	},
}
