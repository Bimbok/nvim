local bimagic_term = nil

return {
  {
    "akinsho/toggleterm.nvim",
    keys = {
      {
        "<leader>gm",
        function()
          if not bimagic_term then
            local Terminal = require("toggleterm.terminal").Terminal
            bimagic_term = Terminal:new({
              cmd = "bimagic", -- Assumes 'bimagic' is in PATH
              hidden = true,
              direction = "float",
              float_opts = {
                border = "curved",
                width = 100,
                height = 25,
                title = " Bimagic Git Wizard ",
              },
              close_on_exit = true,
              on_open = function(term)
                vim.cmd("startinsert!")
                vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
              end,
            })
          end
          bimagic_term:toggle()
        end,
        desc = "Bimagic (Git Wizard)",
      },
    },
  },
}
