return {
  {
    "R-nvim/R.nvim",
    lazy = false,

    config = function()
      require("r").setup({
        R_args = { "--quiet", "--no-save" },

        -- R console size
        min_editor_width = 72,
        rconsole_width = 78,

        hook = {
          on_filetype = function()
            -- Enter to execute
            vim.keymap.set(
              "n",
              "<Enter>",
              "<Plug>RDSendLine",
              { buffer = true }
            )

            -- Enter to execute selected area
            vim.keymap.set(
              "v",
              "<Enter>",
              "<Plug>RSendSelection",
              { buffer = true }
            )
          end,
        },
      })
    end,
  },
}
