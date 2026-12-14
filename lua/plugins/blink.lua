vim.pack.add({
    'https://github.com/saghen/blink.cmp',
})

require('blink.cmp').setup({
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    signature = { enabled = true },

    keymap = {
        preset = 'none',

        ['<C-y>'] = { 'show', 'show_documentation', 'hide_documentation' },

        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<Up>'] = { 'select_prev', 'fallback' },
        ['<Down>'] = { 'select_next', 'fallback' },

        -- Исправлено направление прокрутки (f = forward/вниз, b = backward/вверх)
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },

        ['<Tab>'] = {
            function(cmp)
                if cmp.is_visible() then
                    return cmp.accept()
                elseif cmp.snippet_active() then
                    return cmp.snippet_forward()
                end
                return false
            end,
            'fallback',
        },
        ['<S-Tab>'] = { 'snippet_backward', 'fallback' },
    },

    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = 'normal',
    },

    completion = {
        list = {
            selection = {
                preselect = false,
                auto_insert = false,
            },
        },
        menu = {
            auto_show = true,
            auto_show_delay_ms = 1000,
        },
        ghost_text = {
            enabled = false,
        },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 0,
        },
    },

    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
            lsp = {
                enabled = function()
                    local bufname = vim.api.nvim_buf_get_name(0)
                    -- Явное сравнение с 1, так как в Lua 0 == true
                    return bufname ~= '' and vim.fn.filereadable(bufname) == 1
                end,
            },
        },
    },
})
