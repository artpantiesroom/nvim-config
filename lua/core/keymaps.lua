local map = vim.keymap.set
local platform = require("core.platform")

-- Basics
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", {
  desc = "Toggle file tree",
})

map("n", "<leader>t", "<cmd>ToggleTerm<cr>", {
  desc = "Toggle terminal",
})

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", {
  desc = "Find files",
})

map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", {
  desc = "Search text",
})

map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", {
  desc = "Open buffers",
})

-- Codex CLI
map("n", "<leader>cc", function()
  if not platform.executable("codex") then
    vim.notify(
      "Codex CLI не найден в PATH",
      vim.log.levels.WARN
    )
    return
  end

  vim.cmd("botright vnew")

  -- На маленьком экране Termux горизонтальное окно удобнее.
  if platform.is_termux then
    vim.cmd("resize 12")
  else
    vim.cmd("vertical resize 50")
  end

  vim.cmd("terminal codex")
end, {
  desc = "Open Codex CLI",
})
