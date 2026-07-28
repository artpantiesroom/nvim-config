local M = {}

-- В Termux переменная PREFIX обычно указывает на:
-- /data/data/com.termux/files/usr
local prefix = vim.env.PREFIX or ""

M.is_termux = prefix:find("com.termux", 1, true) ~= nil
M.is_android = vim.fn.has("android") == 1 or M.is_termux
M.is_linux = vim.fn.has("linux") == 1
M.is_arch = vim.fn.executable("pacman") == 1

function M.executable(name)
  return vim.fn.executable(name) == 1
end

function M.exepath(name)
  local path = vim.fn.exepath(name)

  if path == "" then
    return nil
  end

  return path
end

M.python = M.exepath("python3") or M.exepath("python")
M.node = M.exepath("node")
M.git = M.exepath("git")

return M
