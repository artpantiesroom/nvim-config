return {
  "stevearc/conform.nvim",
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        python = { "black" },
        cpp = { "clang_format" },
        lua = { "stylua" },
      },
    })

    vim.keymap.set("n", "<leader>f", function()
      require("conform").format()
    end)
  end
}
