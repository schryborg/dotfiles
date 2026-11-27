return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			-- automatic_enable = {
			-- 	exclude = {
			-- 		"laravel_ls",
			-- 	},
			-- },
			--     ensure_installed = {
			--         'bashls',
			--         'cssls',
			--         'docker_language_server',
			--         'gopls',
			--         'html',
			--         'intelephense',
			--         'jsonls',
			--         'laravel_ls',
			--         'lua_ls',
			--         'stylua',
			--         'sqls',
			--         'ts_ls',
			--     },
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"bashls",
				-- "blade-formatter",
				"cssls",
				"docker_language_server",
				-- "eslint_d",
				"gopls",
				"goimports",
				"html",
				-- "intelephense",
				"jsonls",
				-- "laravel_ls",
				"lua_ls",
				"prettier",
				-- "pint",
				"stylua",
				-- "sqls",
				-- "ts_ls",
			},
			auto_update = true,
			run_on_start = true,
		},
	},
}
