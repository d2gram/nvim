return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        local treesitter = require("nvim-treesitter")

        -- 파서 설치
        treesitter.install({
            "c",
            "cpp",
            "c_sharp",
            "lua",
            "vim",
            "python",
            "javascript",
            "json",
            "html",
            "markdown",
            "markdown_inline",
        })

        -- 하이라이팅 및 자동 들여쓰기
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterSetup", {
                clear = true,
            }),
            pattern = {
                "c",
                "cpp",
                "cs",
                "lua",
                "vim",
                "python",
                "javascript",
                "json",
                "html",
                "markdown",
            },
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)

                if not lang or not vim.treesitter.language.add(lang) then
                    return
                end

                -- Syntax highlighting
                vim.treesitter.start(args.buf, lang)

                -- Indentation
                if vim.treesitter.query.get(lang, "indents") then
                    vim.bo[args.buf].indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
