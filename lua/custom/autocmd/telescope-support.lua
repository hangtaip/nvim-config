local M = {}

function M.setup()
  local group = vim.api.nvim_create_augroup('dotnetAutocmds', { clear = true })

  vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'TelescopeResults',
    command = 'setlocal nofoldenable',
  })
end

return M
