return {
    {
        "mrcjkb/rustaceanvim",
        version = "^5", -- always the latest stable
        ft = { "rust" },
        config = function()
            vim.g.rustaceanvim = {
                -- You can configure Rust Analyzer settings here
                server = {
                    on_attach = function(client, bufnr)
                        -- Keymaps for Rust LSP
                        local opts = { buffer = bufnr, noremap = true, silent = true }
                        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
                        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    end,
                    settings = {
                        ["rust-analyzer"] = {
                            cargo = { allFeatures = true },
                            checkOnSave = true,
                        },
                    },
                },
            }
        end,
    },
}

