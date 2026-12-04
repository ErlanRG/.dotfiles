return {
    -- Vimtex - Latex
    {
        'lervag/vimtex',
        event = { 'BufReadPost', 'BufNewFile' },
        ft = 'tex',
        -- lazy = false, -- we don't want to lazy load VimTeX
        keys = {
            { '<leader>lc', '<cmd>VimtexCompile<cr>', desc = 'Live Preview - LaTeX' },
        },
        init = function()
            local cwd = vim.fn.expand '%:p:h' -- cwd of current buffer
            -- VimTeX configuration goes here, e.g.
            vim.g.vimtex_compiler_method = 'latexmk'
            vim.g.vimtex_compiler_latexmk = {
                aux_dir = cwd .. '/aux',
                out_dir = cwd .. '/out',
            }
            vim.g.vimtex_view_method = 'zathura'
        end,
    },

    -- Typst-preview - Typst
    {
        'chomosuke/typst-preview.nvim',
        keys = {
            { '<leader>lp', '<cmd>TypstPreview<cr>', desc = 'Life Preview - Typst' },
        },
        ft = 'typst',
        version = '1.*',
        opts = {},
    },
}
