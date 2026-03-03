-- used for syntax highlighting (better than nvims regex based default)
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({
			ensure_installed = {
				"rust",
				"cpp",
				"c",
				"python",
				"java",
				"lua",
				"glsl",
				"toml",
				"json",
				"bash",
				"markdown",
				"markdown_inline",
			},
		})

		-- Enable highlighting globally
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
