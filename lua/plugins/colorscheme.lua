return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            vim.cmd [[colorscheme catppuccin]]
            function ColorMyPencils(color)
                color = color or "catppuccin"
                vim.cmd.colorscheme(color)

                vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
                vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

                vim.api.nvim_set_hl(0, "LineNr", { fg = "#cdd6f4", bg = "none" })         -- white relative numbers
            end

            ColorMyPencils()
        end,
    },
}
