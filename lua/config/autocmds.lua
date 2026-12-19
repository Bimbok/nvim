-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local group = vim.api.nvim_create_augroup("ReactConfig", { clear = true })

-- Auto-install dependencies asynchronously when package.json is explicitly saved
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "package.json",
  callback = function(ev)
    if vim.fn.executable("npm") ~= 1 then
      return
    end
    local dir = vim.fn.fnamemodify(ev.file, ":p:h")
    vim.notify("Running npm install...", vim.log.levels.INFO)
    vim.system({ "npm", "install" }, { cwd = dir }, function(res)
      vim.schedule(function()
        if res.code == 0 then
          vim.notify("Dependencies installed!", vim.log.levels.INFO)
        else
          vim.notify("npm install failed (exit " .. res.code .. ")", vim.log.levels.ERROR)
        end
      end)
    end)
  end,
  group = group,
})

local matugen_group = vim.api.nvim_create_augroup("MatugenReload", { clear = true })

vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  group = matugen_group,
  callback = function()
    vim.schedule(function()
      if vim.fn.filereadable(vim.fn.stdpath("config") .. "/colors/matugen.lua") == 1 then
        vim.cmd.colorscheme("matugen")
        package.loaded["lualine.themes.matugen"] = nil
        local ok, lualine = pcall(require, "lualine")
        if ok then
          lualine.setup(lualine.get_config())
        end
      end
    end)
  end,
})
