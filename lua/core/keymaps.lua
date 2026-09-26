local set = vim.keymap.set

set('n', '<leader>ff', vim.lsp.buf.format, { desc = 'Format file' })
set("n", "ZQ", ":q!<CR>", { desc = "Quit without saving" })
-- Показать ошибку под курсором в плавающем окне
vim.keymap.set('n', '<leader>w', vim.diagnostic.open_float, { desc = 'LSP ошибка под курсором' })
