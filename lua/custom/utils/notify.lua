local M = {}

local level_to_hl = {
  [vim.log.levels.TRACE] = 'Comment',
  [vim.log.levels.DEBUG] = 'Comment',
  [vim.log.levels.INFO] = 'MoreMsg',
  [vim.log.levels.WARN] = 'WarningMsg',
  [vim.log.levels.ERROR] = 'ErrorMsg',
}

M.default_timeout = 3000 -- ms

--Echo message briefly and persist in :messages
--@param msg string
--@param level integer|nil vim.log.levels.INFO by default
--@param prefix string|nil prefix like "[roslyn-support]"
--@param timeout integer|nil time in ms before clearing (default 3000)
function M.echo(msg, level, prefix, timeout)
  level = level or vim.log.levels.INFO
  local hl = level_to_hl[level] or 'Normal'
  prefix = prefix or ''
  timeout = timeout or M.default_timeout

  if prefix ~= '' and not msg:find(prefix, 1, true) then
    msg = string.format('%s %s', prefix, msg)
  end

  vim.api.nvim_echo({ { msg, hl } }, false, {})

  vim.defer_fn(function()
    vim.api.nvim_echo({}, false, {})
  end, timeout)

  local ok, notify = pcall(require, 'vim.notify')
  if ok and notify then
    notify(msg, level)
  elseif vim.notify then
    vim.notify(msg, level)
  end
end

return M
