local map = vim.keymap.set

-- basics
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>")
map("n", "<leader>t", "<cmd>ToggleTerm<cr>")

-- telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")

vim.keymap.set("n", "<leader>cc", function()
  vim.cmd("botright vnew")
  vim.cmd("vertical resize 50")
  vim.cmd("terminal codex")
end, { desc = "Open Codex CLI" })
