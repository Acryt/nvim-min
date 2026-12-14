vim.lsp.enable({
    'lua_ls',
    'qmlls',
    'zls',
    'vtsls',
})

-- Настройка отображения ошибок и предупреждений (диагностики)
vim.diagnostic.config({
    virtual_text = false,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})

-- Оставляем диагностику и форматирование, отключаем только подсветку LSP
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client then return end

        -- Отключаем семантическую подсветку LSP, чтобы работала только подсветка Treesitter
        client.server_capabilities.semanticTokensProvider = nil
    end,
})
