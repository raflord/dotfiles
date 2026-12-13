local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- Disable commands history since I miss click it too much when trying to do ':q'
vim.keymap.set("n", "q:", "<nop>")

-- Clear last highlighted word
vim.keymap.set("n", "<leader>h", function()
	vim.cmd("noh")
end, { desc = "clear last highlighted word" })

-- Paste without replacing clipboard content
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Copies or Yank to system clipboard
vim.keymap.set("n", "<leader>Y", [["+Y]], opts)

-- Leader d delete wont remember as yanked/clipboard when delete pasting
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Format using conform
vim.keymap.set({ "n", "v" }, "<leader>f", function()
	require("conform").format({ async = true })
end, { desc = "Format buffer" })

-- Restart neovim
vim.keymap.set("n", "<leader>rr", "<cmd>restart<cr>", { desc = "Restart Neovim (:restart)" })

-- Hightlight yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function(ev)
		local is_loclist = vim.fn.win_gettype() == "loclist"
		local close_cmd = is_loclist and "lclose" or "cclose"

		vim.keymap.set("n", "q", "<cmd>" .. close_cmd .. "<CR>", {
			buffer = ev.buf,
			silent = true,
			desc = "Close quickfix/location list",
		})

		vim.keymap.set("n", "<Esc>", "<cmd>" .. close_cmd .. "<CR>", {
			buffer = ev.buf,
			silent = true,
			desc = "Close quickfix/location list",
		})

		vim.keymap.set("n", "<CR>", "<CR><cmd>" .. close_cmd .. "<CR>", {
			buffer = ev.buf,
			silent = true,
			desc = "Open entry and close quickfix/location list",
		})
	end,
})
