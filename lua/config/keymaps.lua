-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local run_term = nil

local function RunCurrentFile()
  local file = vim.fn.expand("%:p")
  if file == "" then
    vim.notify("No file to run", vim.log.levels.WARN)
    return
  end

  if vim.bo.modified then
    vim.cmd("write")
  end

  local ext = vim.fn.expand("%:e")
  local safe_file = vim.fn.shellescape(file)
  local safe_name = vim.fn.expand("%:t:r"):gsub("[^%w_-]", "_")
  local out_path = vim.fn.shellescape(string.format("/tmp/nvim_run_%s_%s", safe_name, vim.fn.sha256(file):sub(1, 8)))
  local cmd = ""

  if ext == "c" then
    cmd = string.format("gcc %s -o %s && %s", safe_file, out_path, out_path)
  elseif ext == "cpp" or ext == "cc" then
    cmd = string.format("g++ %s -o %s && %s", safe_file, out_path, out_path)
  elseif ext == "py" then
    cmd = string.format("python3 %s", safe_file)
  elseif ext == "js" then
    cmd = string.format("node %s", safe_file)
  elseif ext == "java" then
    cmd = string.format("java %s", safe_file)
  elseif ext == "sh" then
    cmd = string.format("bash %s", safe_file)
  elseif ext == "go" then
    cmd = string.format("go run %s", safe_file)
  elseif ext == "asm" then
    local obj_path = vim.fn.shellescape(string.format("/tmp/nvim_run_%s_%s.o", safe_name, vim.fn.sha256(file):sub(1, 8)))
    cmd = string.format("nasm -f elf64 %s -o %s && ld %s -o %s && %s", safe_file, obj_path, obj_path, out_path, out_path)
  elseif ext == "rs" then
    cmd = string.format("rustc %s -o %s && %s", safe_file, out_path, out_path)
  else
    vim.notify("Unsupported file type: " .. ext, vim.log.levels.ERROR)
    return
  end

  if run_term then
    pcall(function()
      run_term:shutdown()
    end)
  end

  run_term = require("toggleterm.terminal").Terminal:new({
    cmd = cmd,
    direction = "float",
    close_on_exit = false,
    hidden = true,
    cwd = vim.fn.expand("%:p:h"),
  })
  run_term:toggle()
end

-- Run current file with <leader>cL
vim.keymap.set("n", "<leader>cL", RunCurrentFile, { noremap = true, silent = true, desc = "Run Current File" })
