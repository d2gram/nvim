return {
  "petertriho/nvim-scrollbar",
  config = function()
    require("scrollbar").setup({
      scrollbar = {
        preset = "zed",
        profiles = {
          {
            match = { filetypes = { "markdown", "text" } },
            preset = "minimal",
          },
          {
            match = { filetypes = { "lua" } },
            preset = "review",
          },
        },
      },
    })
  end,
}
