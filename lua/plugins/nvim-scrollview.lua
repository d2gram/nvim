return {
    "dstein64/nvim-scrollview",
    event = "VeryLazy",
    opts = {
        excluded_filetypes = {
            "neo-tree",
            "neo-tree-popup",
            "TelescopePrompt",
        },
        current_only = false,
        base = "right",
        column = 1,
        signs_on_startup = {
            "diagnostics",
            "search",
        },
    },
}
