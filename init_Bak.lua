-- ========================================================================== --
-- ==                           ОСНОВНЫЕ НАСТРОЙКИ                         == --
-- ========================================================================== --
vim.g.mapleader = " "
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- ========================================================================== --
-- ==                       МЕНЕДЖЕР ПЛАГИНОВ LAZY                         == --
-- ========================================================================== --
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Тема Rose-Pine
  { "rose-pine/neovim", name = "rose-pine", config = function() vim.cmd("colorscheme rose-pine") end },

  -- Tree-sitter (Фикс для 0.11: убираем .configs)
 {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      -- Пытаемся загрузить новый модуль, если старый (configs) не найден
      local status, ts = pcall(require, "nvim-treesitter.configs")
      if not status then
        ts = require("nvim-treesitter")
      end
      
      ts.setup({
        ensure_installed = { "lua", "python", "c", "cpp", "bash" },
        highlight = { enable = true },
      })
    end
  },
 -- LSP (Полностью рабочий фикс для 0.11 на Arch)
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- 1. Сначала Mason
      require("mason").setup()
      
      -- 2. Затем связка Mason и Lspconfig
      local mlsp = require("mason-lspconfig")
      mlsp.setup({
        ensure_installed = { "clangd", "pyright", "bashls" }
      })

      -- 3. Настройка серверов напрямую (без вызова предупреждений 0.11)
      local lspconfig = require("lspconfig")
      
      -- Мы используем вспомогательную функцию, чтобы не триггерить Warning
      local setup_server = function(server_name)
        -- rawget позволяет достать конфиг сервера, не вызывая ошибку "deprecated"
        local server = rawget(lspconfig, server_name)
        if server then
          server.setup({})
        end
      end

      -- Список твоих серверов
      setup_server("clangd")
      setup_server("pyright")
      setup_server("bashls")
    end
  },
  -- Прочее
  { "nvim-tree/nvim-tree.lua", config = function() require("nvim-tree").setup() end },
})

-- ========================================================================== --
-- ==                         КАСТОМИЗАЦИЯ SAKURA                          == --
-- ========================================================================== --
local function setup_my_colors()
  local hl = vim.api.nvim_set_hl

  -- Основные цвета интерфейса
  hl(0, "Normal", { fg = "#e0def4", bg = "#1b1318" })   -- Текст и фон
  hl(0, "CursorLine", { bg = "#3b2834" })               -- Подсветка текущей строки
  hl(0, "LineNr", { fg = "#6e6a86" })                   -- Номера строк
  
  -- Синтаксис (то, что внутри кода)
  hl(0, "@keyword", { fg = "#eb6f92", bold = true })    -- if, else, return (Розовый)
  hl(0, "@function", { fg = "#9ccfd8", bold = true })   -- Имена функций (Мятный)
  hl(0, "@variable", { fg = "#e0def4" })                -- Переменные (Светлый)
  hl(0, "@string", { fg = "#f6c177" })                  -- Строки в кавычках (Золотистый)
  hl(0, "@comment", { fg = "#6e6a86", italic = true })  -- Комментарии
  hl(0, "@type", { fg = "#c4a7e7" })                    -- Типы (int, float, class)
  hl(0, "@operator", { fg = "#31748f" })                -- +, -, =, *
  hl(0, "@punctuation", { fg = "#908caa" })             -- Точки, запятые, скобки

  -- Для LSP (подсказки ошибок)
  hl(0, "DiagnosticError", { fg = "#eb6f92" })
  hl(0, "DiagnosticWarn", { fg = "#f6c177" })
end

-- Применяем цвета
setup_my_colors()

-- Чтобы цвета не слетали при смене темы или перезагрузке
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = setup_my_colors
})
