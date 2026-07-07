return {
    {
        "neovim/nvim-lspconfig",

        config = function()
            -- Enable LSP completion support for nvim-cmp
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Diagnostics
            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                float = {
                    border = "rounded",
                    source = "always",
                },
            })

            -- Faster CursorHold
            vim.o.updatetime = 250

            -- Show diagnostics automatically on hover
            vim.api.nvim_create_autocmd("CursorHold", {
                callback = function()
                    vim.diagnostic.open_float(nil, {
                        focus = false,
                        scope = "cursor",
                    })
                end,
            })

            -- Manual diagnostic popup
            vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {
                desc = "Show diagnostics",
            })

            -- Rust
            vim.lsp.config("rust_analyzer", {
                capabilities = capabilities,
                settings = {
                    ["rust-analyzer"] = {
                        cargo = {
                            features = "all",
                        },

                        check = {
                            command = "clippy",
                        },

                        imports = {
                            group = {
                                enable = false,
                            },
                        },

                        completion = {
                            postfix = {
                                enable = false,
                            },
                        },
                    },
                },
            })

            vim.lsp.enable("rust_analyzer")

            -- Bash
            if vim.fn.executable("bash-language-server") == 1 then
                vim.lsp.config("bashls", {
                    capabilities = capabilities,
                })
                vim.lsp.enable("bashls")
            end

            -- Python (Ruff)
            if vim.fn.executable("ruff") == 1 then
                vim.lsp.config("ruff", {
                    capabilities = capabilities,
                })
                vim.lsp.enable("ruff")
            end

            -- LaTeX
            if vim.fn.executable("texlab") == 1 then
                vim.lsp.config("texlab", {
                    capabilities = capabilities,
                })
                vim.lsp.enable("texlab")
            end

            -- Nix
            if vim.fn.executable("nil") == 1 then
                vim.lsp.config("nil_ls", {
                    capabilities = capabilities,
                })
                vim.lsp.enable("nil_ls")
            end
        end,
    },
}
