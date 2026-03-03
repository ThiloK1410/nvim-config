return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false,
		opts = {
			window = {
				mappings = {
					["L"] = "open",
					["H"] = "close_node",
				},
			},
		},
		keys = {
			{
				"<leader>f",
				"<CMD>Neotree toggle=true<cr>",
				mode = { "v", "n", "i", "t" },
				desc = "open/close neotree file browser",
			},
		},
	},
}
