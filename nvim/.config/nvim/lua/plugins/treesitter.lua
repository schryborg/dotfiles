return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"bash",
			-- "blade",
			"css",
			"html",
			-- "javascript",
			"json",
			"lua",
			"markdown",
			-- "php",
			-- "typescript",
			"yaml",
		})
		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"bash",
				-- "blade",
				"css",
				"html",
				-- "javascript",
				"json",
				"lua",
				"markdown",
				-- "php",
				-- "typescript",
				"yaml",
			},
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
