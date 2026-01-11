local roslyn_support = require 'custom.utils.roslyn-support'
local notify = require 'custom.utils.notify'

local ROSLYN_SUPPORT_OPTS = {
  threshold = 128,
  bump_to = 1024,
}

local function on_attach_roslyn(client, bufnr)
  if client.name == 'roslyn' then
    local prefix = '[roslyn-support]'
    notify.echo('test on_init', vim.log.levels.WARN, prefix)
    roslyn_support.setup(ROSLYN_SUPPORT_OPTS)

    vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
      buffer = bufnr,
      group = vim.api.nvim_create_augroup('RoslynCodeLensRefresh', { clear = true }),
      callback = function()
        vim.lsp.codelens.refresh()
      end,
      desc = 'Refresh roslyn Code Lens after save',
    })
  end
end

return {
  {
    'seblyng/roslyn.nvim',
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = {
      filewatching = 'off',
      vim.lsp.config('roslyn', {
        on_attach = on_attach_roslyn,
        settings = roslyn_support.settings,
      }),
    },
    ft = { 'cs', 'razor' },
    init = function()
      vim.filetype.add {
        extension = {
          razor = 'razor',
          cshtml = 'razor',
        },
      }
    end,
  },
}
