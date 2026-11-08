-- local notify = require 'custom.utils.notify'
-- local prefix = '[roslyn-support]'
--
-- local ROSLYN_SUPPORT_OPTS = {
--   threshold = 128,
--   bump_to = 1024,
-- }

local M = {}

M.find_project_root = function(start_path)
  return vim.lsp.util.root.find({ '.sln', '.slnx', '.csproj' }, start_path)
end

M.root_dir = function(fname)
  local util = vim.lsp.util
  local root = util.root.find({ '.sln', '.slnx', '.git' }, fname)
  if root then
    return root
  end

  local project_root = util.root.find({ '.csproj' }, fname)
  if project_root then
    return project_root
  end

  return util.root.dirname(fname)
end

-- M.on_attach = function(client, bufnr)
--   notify.echo('Roslyn attached! Running inotify check.' .. prefix, vim.log.levels.WARN, prefix)
--   M.setup(ROSLYN_SUPPORT_OPTS)
--
--   vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
--     buffer = bufnr,
--     group = vim.api.nvim_create_augroup('RoslynCodeLensRefresh', { clear = true }),
--     callback = function()
--       vim.lsp.codelens.refresh()
--     end,
--     desc = 'Refresh roslyn Code Lens after save',
--   })
-- end

M.settings = {
  ['csharp|background_analysis'] = {
    dotnet_analyzer_diagnostics_scope = 'fullSolution',
    dotnet_compiler_diagnostics_scope = 'fullSolution',
  },
  ['csharp|inlay_hints'] = {
    csharp_enable_inlay_hints_for_implicit_object_creation = true,
    csharp_enable_inlay_hints_for_implicit_variable_types = true,
    csharp_enable_inlay_hints_for_lambda_parameter_types = true,
    csharp_enable_inlay_hints_for_types = true,
    dotnet_enable_inlay_hints_for_indexer_parameters = true,
    dotnet_enable_inlay_hints_for_literal_parameters = true,
    dotnet_enable_inlay_hints_for_object_creation_parameters = true,
    dotnet_enable_inlay_hints_for_other_parameters = true,
    dotnet_enable_inlay_hints_for_parameters = true,
    dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
    dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
    dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
  },
  ['csharp|code_lens'] = {
    dotnet_enable_references_code_lens = true,
    dotnet_enable_tests_code_lens = true,
  },
  ['csharp|completion'] = {
    dotnet_provide_regex_completions = true,
    dotnet_show_completion_items_from_unimportant_namespaces = true,
    dotnet_show_name_completion_suggestions = true,
  },
  ['csharp|symbol_search'] = {
    dotnet_search_reference_assemblies = true,
  },
  ['csharp|formatting'] = {
    dotnet_organize_imports_on_format = true,
  },
}

-- M.setup = function(opts)
--   -- local cwd = vim.fn.getcwd()
--   -- local project_root = M.find_project_root(cwd)
--   --
--   -- if not project_root then
--   --   notify.echo('no .sln or .csproj found', vim.log.levels.WARN, prefix)
--   --   return
--   -- end
--
--   local current = opts.threshold
--   local handle = io.popen 'cat /proc/sys/fs/inotify/max_user_instances'
--
--   if handle then
--     local content = handle:read '*a'
--     handle:close()
--     local parsed = tonumber(content)
--     if parsed then
--       current = parsed
--     end
--   else
--     notify.echo('Failed to read /proc/sys/fs/inotify/max_user_instances', vim.log.levels.WARN, prefix)
--   end
--
--   if current > opts.threshold then
--     notify.echo(string.format('already bumped ( %d - skipping', opts.bump_to), vim.log.levels.DEBUG, prefix)
--     return
--   end
--
--   local cmd = string.format('sudo sysctl -w fs.inotify.max_user_instances=1024 > /dev/null 2>&1', opts.bump_to)
--   local ok = os.execute(cmd)
--
--   if ok then
--     notify.echo(string.format('dotnet project detected - bumped fs.inotify.max_user_instances to %d', opts.bump_to), vim.log.levels.INFO, prefix)
--   else
--     notify.echo('Failed to bump fs.inotify.max_user_instances (sudo required)', vim.log.levels.WARN, prefix)
--   end
-- end

return M
