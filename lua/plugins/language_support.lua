return {
    -- TOML
    'cespare/vim-toml',

    -- YAML
    {
        "cuducos/yaml.nvim",
        ft = { "yaml" },
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
        },
    },

    -- LaTeX
    {
        "lervag/vimtex",
        ft = { "tex" },
        lazy = false,
        init = function()
            vim.g.vimtex_view_method = "zathura"
            vim.g.vimtex_mappings_enabled = false
        end,
    },

    -- Fish
    'khaveesh/vim-fish-syntax',

    -- Markdown
    {
        "plasticboy/vim-markdown",
        ft = { "markdown" },
        dependencies = {
            "godlygeek/tabular",
        },
        config = function()
            -- Never fold
            vim.g.vim_markdown_folding_disabled = 1

            -- Support front matter
            vim.g.vim_markdown_frontmatter = 1

            -- Keep list indentation
            vim.g.vim_markdown_new_list_item_indent = 0

            -- Don't auto-insert bullets when wrapping
            vim.g.vim_markdown_auto_insert_bullets = 0
        end,
    },
}
