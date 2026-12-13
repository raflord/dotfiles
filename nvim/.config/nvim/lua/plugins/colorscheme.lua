return {
	{
		"webhooked/kanso.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("kanso").setup({
				background = { dark = "zen", light = "pearl" },
				foreground = "saturated",
			})
			-- vim.cmd.colorscheme("kanso")
		end,
	},
	{
		"slugbyte/lackluster.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local lackluster = require("lackluster")
			local color = lackluster.color
			lackluster.setup({
				disable_plugin = {
					rainbow_delimiter = true,
				},
				tweak_background = {
					menu = color.gray1,
					popup = color.gray1,
				},
			})
			vim.cmd.colorscheme("lackluster-night")
		end,
	},
}
