vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
})

require('nvim-treesitter').install({
    'lua',
    'vim',
    'vimdoc',
    'query',
    'markdown',
    'markdown_inline',
    'qmljs',
    'zig',
    'typescript',
    'javascript',
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = '*',
    callback = function(args)
        -- Включаем подсветку Treesitter
        local ok = pcall(vim.treesitter.start, args.buf)
        if ok then
            -- Отключаем устаревшую regex-подсветку Vim
            vim.bo[args.buf].syntax = 'OFF'
            -- Включаем умные отступы от nvim-treesitter
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
