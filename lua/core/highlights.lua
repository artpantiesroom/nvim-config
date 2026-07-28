local set = vim.api.nvim_set_hl

set(0, "Normal", { fg = "#cdd6f4", bg = "#2b1d27" })

-- Base groups
set(0, "Tag", { fg = "#89b4fa" })
set(0, "String", { fg = "#a6e3a1" })
set(0, "Identifier", { fg = "#f9e2af" })
set(0, "Statement", { fg = "#f38ba8" })
set(0, "Comment", { fg = "#7f849c", italic = true })

-- HTML Treesitter
set(0, "@tag.html", { fg = "#89b4fa" })
set(0, "@tag.builtin.html", { fg = "#89b4fa" })
set(0, "@tag.attribute.html", { fg = "#f9e2af" })
set(0, "@string.html", { fg = "#a6e3a1" })
set(0, "@text.html", { fg = "#cdd6f4" })
set(0, "@markup.heading.html", { fg = "#fab387", bold = true })

-- CSS
set(0, "@property.css", { fg = "#89b4fa" })
set(0, "@string.css", { fg = "#a6e3a1" })
set(0, "@number.css", { fg = "#fab387" })
set(0, "@type.css", { fg = "#f9e2af" })
