local M = {}

function M.setup()
  -- [[ Basic Autocommands ]]
  --  See `:help lua-guide-autocommands`
  local autocmd_dir = vim.fn.stdpath 'config' .. '/lua/custom/autocmd'

  for _, file in ipairs(vim.fn.globpath(autocmd_dir, '*.lua', false, true)) do
    if not file:match 'init.lua' then
      local modname = 'custom.autocmd.' .. vim.fn.fnamemodify(file, ':t:r')
      local ok, mod = pcall(require, modname)

      if not ok then
        vim.notify('Failed to load autocmd: ' .. modname .. '\n' .. mod, vim.log.levels.ERROR)
      else
        if type(mod.setup) == 'function' then
          mod.setup()
        end
      end
    end
  end
end

return M
