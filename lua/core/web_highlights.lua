local set = vim.api.nvim_set_hl

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "html", "css" },
  callback = function()
    -- HTML
    set(0, "@tag.html", { fg = "#89b4fa" })
    set(0, "@tag.builtin.html", { fg = "#89b4fa" })
    set(0, "@tag.attribute.html", { fg = "#f9e2af" })
    set(0, "@string.html", { fg = "#a6e3a1" })
    set(0, "@markup.heading.html", { fg = "#fab387", bold = true })

    -- CSS
    set(0, "@property.css", { fg = "#89b4fa" })
    set(0, "@string.css", { fg = "#a6e3a1" })
    set(0, "@number.css", { fg = "#fab387" })
    set(0, "@type.css", { fg = "#f9e2af" })
    set(0, "@keyword.css", { fg = "#f38ba8" })
  end,
})
