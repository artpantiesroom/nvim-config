vim.g.mapleader = " "

vim.opt.termguicolors = true
vim.opt.cursorline = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

local number_group = vim.api.nvim_create_augroup("DynamicLineNumbers", {
  clear = true,
})

local function relative_numbers()
  vim.wo.number = true
  vim.wo.relativenumber = true
end

local function absolute_numbers()
  vim.wo.number = true
  vim.wo.relativenumber = false
end

-- Normal mode: relative numbers
vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "FocusGained", "InsertLeave", "CmdlineLeave" }, {
  group = number_group,
  callback = relative_numbers,
})

-- Insert mode: absolute numbers
vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
  group = number_group,
  callback = absolute_numbers,
})
