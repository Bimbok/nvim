return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        if vim.fn.filereadable(vim.fn.stdpath("config") .. "/colors/matugen.lua") == 1 then
          vim.cmd.colorscheme("matugen")
        else
          vim.cmd.colorscheme("tokyonight")
        end
      end,
    },
  },
}
