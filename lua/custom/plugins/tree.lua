return {
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
    },
    cmd = { 'NvimTreeToggle', 'NvimTreeFocus' },
    keys = {
      { '<leader>e', '<cmd>NvimTreeToggle<cr>', desc = 'Toggle file explorer' },
      { '<leader>fe', '<cmd>NvimTreeFocus<cr>', desc = 'Focus file explorer' },
    },
    opts = function()
      local function my_on_attach(bufnr)
        local api = require 'nvim-tree.api'

        -- keep default mappings
        api.config.mappings.default_on_attach(bufnr)

        local function opts(desc)
          return {
            desc = 'nvim-tree: ' .. desc,
            buffer = bufnr,
            noremap = true,
            silent = true,
            nowait = true,
          }
        end

        -- your custom split/tab mappings:
        vim.keymap.set('n', 'v', api.node.open.vertical, opts 'Open: Vertical Split')
        vim.keymap.set('n', 's', api.node.open.horizontal, opts 'Open: Horizontal Split')
        vim.keymap.set('n', 't', api.node.open.tab, opts 'Open: New Tab')
      end

      return {
        disable_netrw = true,
        hijack_cursor = true,
        view = {
          width = 35,
          side = 'left',
        },
        renderer = {
          highlight_git = true,
          highlight_opened_files = 'name',
          icons = {
            glyphs = {
              folder = {
                arrow_closed = '▶',
                arrow_open = '▼',
              },
            },
          },
        },
        update_focused_file = {
          enable = true,
          update_cwd = true,
        },
        git = {
          enable = true,
          ignore = false,
        },
        filters = {
          dotfiles = false,
        },
        actions = {
          open_file = {
            quit_on_open = false,
          },
        },
        on_attach = my_on_attach,
      }
    end,
  },
}
