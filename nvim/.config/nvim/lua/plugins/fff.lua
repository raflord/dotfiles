return {
	"dmtrKovalenko/fff",
	build = function()
		require("fff.download").download_or_build_binary()
	end,
	lazy = false,
	config = function()
		local fff = require("fff")
		fff.setup({
			lazy_sync = true,
			layout = {
				width = 0.8,
				height = 0.8,
				preview_position = "right",
				preview_size = 0.6,
				prompt_position = "top",
				border = "rounded",
				flex = {
					size = 120,
					wrap = "top",
				},
			},

			debug = {
				show_scores = true,
			},

			preview = {
				enabled = true,
			},

			file_picker = {
				fuzzy_query_highlighting = true,
			},

			-- Includes hidden files, while respecting Git ignore rules.
			follow_symlinks = false,

			grep = {
				smart_case = true,
				modes = {
					"plain",
					"regex",
					"fuzzy",
					"definition_only",
				},
			},
		})

		-- Helper function for setting keymaps
		local keymap = function(key, callback, desc)
			vim.keymap.set("n", key, callback, { desc = desc })
		end

		-- Find Files
		keymap("<leader>sf", function()
			require("fff").find_files()
		end, "Find Files")

		-- Grep
		keymap("<leader>sg", function()
			fff.live_grep()
		end, "Grep")

		-- Find Config File
		keymap("<leader>sn", function()
			fff.find_files_in_dir(vim.fn.stdpath("config"))
		end, "Find Config File")
	end,
}
