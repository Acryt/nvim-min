vim.pack.add({
    'https://github.com/saghen/blink.cmp',
})

require('blink.cmp').setup({
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    signature = { enabled = true },

    keymap = {
        -- Отключаем встроенные пресеты блинка, чтобы полностью контролировать клавиши
        preset = 'none',

        -- Твои кастомные маппинги, которые ты настроил
        ['<C-y>'] = { 'show', 'show_documentation', 'hide_documentation' },

        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<C-b>'] = { 'scroll_documentation_down', 'fallback' },
        ['<C-f>'] = { 'scroll_documentation_up', 'fallback' },

        -- ИСПРАВЛЕННЫЙ ТАБ: Ставит отступ или принимает подсказку БЕЗ Lua-ошибок
        ['<Tab>'] = {
            function(cmp)
                -- 1. Если меню/призрачный текст на экране — Tab жестко его принимает
                if cmp.is_visible() then
                    return cmp.accept()
                    -- 2. Если ты развернул сниппет — прыгаем по его полям вперед
                elseif cmp.snippet_active() then
                    return cmp.snippet_forward()
                end
                -- 3. Если ничего из этого нет — возвращаем false,
                -- чтобы сработал 'fallback' и поставился обычный отступ
                return false
            end,
            'fallback'
        },
        ['<Down>'] = {
            function(cmp)
                if cmp.is_visible() then
                    return cmp.select_next()
                end
                return false
            end,
            'fallback'
        },
        ['<Up>'] = {
            function(cmp)
                if cmp.is_visible() then
                    return cmp.select_prev()
                end
                return false
            end,
            'fallback'
        },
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
            }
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
        }
    },
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer', 'codeium' },
        providers = {
            lsp = {
                enabled = function()
                    local bufname = vim.api.nvim_buf_get_name(0)
                    return bufname ~= '' and vim.fn.filereadable(bufname)
                end,
            },
            codeium = {
                name = 'Codeium',
                module = 'codeium.blink',
                async = true,
                enabled = function()
                    local bufname = vim.api.nvim_buf_get_name(0)
                    return bufname ~= '' and vim.fn.filereadable(bufname)
                end,
            },
        },
    },
})
