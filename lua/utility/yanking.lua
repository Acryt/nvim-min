vim.api.nvim_set_hl(0, "CustomYankHighlight", {
  bg = "#ff9e64",
  fg = "#1a1b26",
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight yank",
  group = vim.api.nvim_create_augroup("double-highlight-yank", { clear = true }),
  callback = function()
    local opts = {
      higroup = "CustomYankHighlight",
      timeout = 200,
    }
    vim.highlight.on_yank(opts)
  end,
})

