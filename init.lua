-- init.lua

require("core.options")
require("core.keymaps")

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- загрузка плагинов
require("lazy").setup({
  { import = "plugins" }
})
vim.cmd("colorscheme sex")

require("core.web_highlights")
