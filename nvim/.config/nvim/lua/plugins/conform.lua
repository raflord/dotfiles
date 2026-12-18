return {
	"stevearc/conform.nvim",
	event = { "BufWrite", "BufWritePre" },
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				bash = { "shfmt" },
				c = { "clang-format" },
				css = { "biome-check" },
				go = { "gofumpt", "goimports" },
				html = { "superhtml" },
				javascript = { "biome-check" },
				javascriptreact = { "biome-check" },
				json = { "biome-check" },
				jsonc = { "biome-check" },
				lua = { "stylua" },
				python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
				toml = { "tombi" },
				typescript = { "biome-check" },
				typescriptreact = { "biome-check" },
				xml = { "xmlformatter" },
				yaml = { "yamlfmt" },
				zig = { "zigfmt" },
			},
			-- format_on_save = {
			-- 	timeout_ms = 500,
			-- 	lsp_format = "fallback",
			-- },
			default_format_opts = {
				timeout_ms = 500,
				lsp_format = "fallback",
			},
		})
	end,
}
