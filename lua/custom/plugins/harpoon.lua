return {
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim', 'nvim-telescope/telescope.nvim' },
    config = function()
      local harpoon = require 'harpoon'
      require('harpoon'):setup()

      harpoon:extend {
        UI_CREATE = function(cx)
          vim.schedule(function()
            local map = function(keys, func, desc, mode)
              mode = mode or 'n'
              vim.keymap.set(mode, keys, func, { buffer = cx.bufnr, desc = 'Harpoon: ' .. desc })
            end

            map('<M-\\>', function()
              harpoon.ui:select_menu_item { vsplit = true }
            end, 'Open Vertical Tab', 'n')
            map('<M-->', function()
              harpoon.ui:select_menu_item { split = true }
            end, 'Open Horizontal Tab', 'n')
            map('<M-t>', function()
              harpoon.ui:select_menu_item { tabedit = true }
            end, 'Edit Tab', 'n')
          end)
        end,
      }
    end,
    keys = function()
      local harpoon = require 'harpoon'

      return {
        {
          '<F3>a',
          function()
            harpoon:list():add()
          end,
          desc = '[H]arpoon: Add',
        },
        -- {
        --   '<leader>ft',
        --   function()
        --     toggle_telescope(harpoon:list())
        --   end,
        --   desc = 'Harpoon (Telescope)',
        -- },
        {
          '<F3>fh',
          function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
          end,
          desc = '[H]arpoon (Default)',
        },
        {
          '<F3>h',
          function()
            harpoon:list():select(1)
          end,
          desc = '[H]arpoon: First',
        },
        {
          '<F3>t',
          function()
            harpoon:list():select(2)
          end,
          desc = '[H]arpoon: Second',
        },
        {
          '<F3>n',
          function()
            harpoon:list():select(3)
          end,
          desc = '[H]arpoon: Third',
        },
        {
          '<F3>s',
          function()
            harpoon:list():select(4)
          end,
          desc = '[H]arpoon: Fourth',
        },

        -- Toggle previous & next buffers stored within Harpoon list
        {
          '<F3>,',
          function()
            harpoon:list():prev()
          end,
          desc = '[H]arpoon: Previous',
        },
        {
          '<F3>.',
          function()
            harpoon:list():next()
          end,
          desc = '[H]arpoon: Next',
        },
      }
    end,
  },
}
