return {
	{
		"nvim-mini/mini.nvim",
		version = false,
		config = function()
			require("mini.comment").setup()
			require("mini.diff").setup()
			require("mini.icons").setup()
			require("mini.indentscope").setup()
			require("mini.pairs").setup()
			require("mini.tabline").setup()
		end,
	},
}
