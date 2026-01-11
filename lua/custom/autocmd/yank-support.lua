local M = {}

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`

function M.setup()
  local group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true })

  vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = group,
    callback = function()
      vim.hl.on_yank()
    end,
  })
end

return M
