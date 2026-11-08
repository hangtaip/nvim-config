local roslyn_support = require 'custom.utils.roslyn-support'

return {
  {
    'seblyng/roslyn.nvim',
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = {
      filewatching = 'off',
      config = vim.lsp.config('roslyn', {
        cmd = {
          'roslyn-language-server',
          '--stdio',
          '--daemon-mode',
          '--clientProcessId',
          tostring(vim.uv.os_getpid()),
          '--telemetryLevel',
          'off',
        },
        settings = roslyn_support.settings,
      }),
    },
    ft = { 'cs', 'fs', 'razor' },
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
