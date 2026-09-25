local opt = vim.opt

opt.scrolloff = 8

opt.nu = true
opt.relativenumber = true

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

opt.smartindent = true

opt.wrap = false -- auto Zeilenumbruch

opt.termguicolors = true

-- opt.colorcolumn = "80"
opt.signcolumn = "yes"

opt.updatetime = 50

-- opt.wildmenu = true
-- opt.wildmode = "longest:full"

-- vim.cmd("colorscheme carbonfox")
vim.cmd("colorscheme cyborg")

require("lualine").setup({
	options = {
		theme = "cyborg",
	},
})
