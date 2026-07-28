return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
  },

  config = function()
    local dap = require("dap")
    local dapui = require("dapui")
    local platform = require("core.platform")

    dapui.setup()

    -- UI auto open
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end

    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end

    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

-- =========================
-- PYTHON DEBUGGER
-- =========================

if platform.python then
  dap.adapters.python = {
    type = "executable",
    command = platform.python,
    args = {
      "-Xfrozen_modules=off",
      "-m",
      "debugpy.adapter",
    },
    options = {
      env = {
        PYDEVD_DISABLE_FILE_VALIDATION = "1",
      },
    },
  }

  dap.configurations.python = {
    {
      type = "python",
      request = "launch",
      name = "Launch current file",
      program = "${file}",
      python = platform.python,
    },
  }
else
  vim.schedule(function()
    vim.notify(
      "Python не найден: Python DAP отключён",
      vim.log.levels.WARN
    )
  end)
end
-- =========================
-- C/C++ DEBUGGER
-- =========================

if platform.executable("lldb-dap") then
  dap.adapters.lldb = {
    type = "executable",
    command = "lldb-dap",
    name = "lldb",
  }

  dap.configurations.cpp = {
    {
      name = "Launch C++ file",
      type = "lldb",
      request = "launch",
      program = function()
        return vim.fn.input(
          "Path to executable: ",
          vim.fn.getcwd() .. "/",
          "file"
        )
      end,
      cwd = "${workspaceFolder}",
      stopOnEntry = false,
      args = {},
    },
  }

  dap.configurations.c = dap.configurations.cpp
end
    -- =========================
    -- KEYBINDS
    -- =========================

    vim.keymap.set("n", "<F5>", dap.continue)
    vim.keymap.set("n", "<F10>", dap.step_over)
    vim.keymap.set("n", "<F11>", dap.step_into)
    vim.keymap.set("n", "<F12>", dap.step_out)

    vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint)

    vim.keymap.set("n", "<leader>dr", dap.repl.open)
  end,
}
