return {
{
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
        "neovim/nvim-lspconfig",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
    },
    config = function()
        local cmp = require("cmp")

        cmp.setup({
            snippet = {
                expand = function(args)
                    vim.snippet.expand(args.body)
                end,
            },

            sources = cmp.config.sources({
                { name = "nvim_lsp" },
            }, {
                { name = "path" },
            }),

            experimental = {
                ghost_text = true,
            },
        })

        cmp.setup.cmdline(":", {
            sources = cmp.config.sources({
                { name = "path" },
            }),
        })
    end,
}
}
