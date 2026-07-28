local function apply_my_theme()
    local hl = vim.api.nvim_set_hl

    -- Общие настройки (Фон и основной текст)
    hl(0, "Normal", { fg = "#d81b60", bg = "#1f1d2e" }) -- Розовый текст, темно-фиолетовый фон
    hl(0, "CursorLine", { bg = "#26233a" })
    
    -- Синтаксис (Стандартный)
    hl(0, "Keyword", { fg = "#6ef8be", bold = true })   -- if, return, void
    hl(0, "Type", { fg = "#fc7575" })                  -- int, char, struct
    hl(0, "String", { fg = "#e9ff81" })                -- "текст"
    hl(0, "Function", { fg = "#6aa2ff", bold = true }) -- Функции
    hl(0, "Comment", { fg = "#6e6a86", italic = true })

    -- ТЕ САМЫЕ НАСТРОЙКИ ДЛЯ TREESITTER (Чтобы printf ожил)
    hl(0, "@function.builtin", { fg = "#6aa2ff", bold = true }) -- printf, scanf
    hl(0, "@function.call", { fg = "#6aa2ff" })                -- любой вызов функции
    hl(0, "@variable", { fg = "#ebbcba" })                     -- переменные
    hl(0, "@keyword", { link = "Keyword" })
    hl(0, "@type", { link = "Type" })
    hl(0, "@operator", { fg = "#6de5ff" })
end

-- Применяем тему
apply_my_theme()
