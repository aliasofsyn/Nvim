return {
  {
    'akinsho/toggleterm.nvim',
    version = '*', -- use latest stable
    config = function()
      require('toggleterm').setup {
        size = 15,
        open_mapping = [[<C-\>]], -- Ctrl+\ to toggle last terminal
        shade_terminals = true,
        shading_factor = 2,
        direction = 'horizontal', -- default
        start_in_insert = true,
        persist_size = true,
        close_on_exit = false,
        float_opts = {
          border = 'curved',
          winblend = 8,
        },
      }

      -- ─────────────────────────────────────────────
      -- Open / toggle specific terminals
      -- ─────────────────────────────────────────────
      vim.keymap.set('n', '<leader>t1', '<cmd>ToggleTerm 1<CR>', { desc = 'Terminal 1' })
      vim.keymap.set('n', '<leader>t2', '<cmd>ToggleTerm 2<CR>', { desc = 'Terminal 2' })
      vim.keymap.set('n', '<leader>t3', '<cmd>ToggleTerm 3<CR>', { desc = 'Terminal 3' })
      vim.keymap.set('n', '<leader>t4', '<cmd>ToggleTerm 4<CR>', { desc = 'Terminal 4' })

      -- Layout-specific terminals
      vim.keymap.set('n', '<leader>th', '<cmd>ToggleTerm direction=horizontal<CR>', { desc = 'Horizontal terminal' })
      vim.keymap.set('n', '<leader>tv', '<cmd>ToggleTerm direction=vertical<CR>', { desc = 'Vertical terminal' })
      vim.keymap.set('n', '<leader>tf', '<cmd>ToggleTerm direction=float<CR>', { desc = 'Floating terminal' })

      -- Simple toggle (last used terminal)
      vim.keymap.set('n', '<leader>tt', '<cmd>ToggleTerm<CR>', { desc = 'Toggle terminal' })

      -- ─────────────────────────────────────────────
      -- Terminal-mode keymaps
      -- ─────────────────────────────────────────────
      function _G.set_terminal_keymaps()
        local opts = { buffer = 0 }

        -- Exit terminal mode
        vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], opts)

        -- Window navigation from terminal mode
        vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], opts)
        vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], opts)
        vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], opts)
        vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], opts)
      end

      vim.cmd 'autocmd! TermOpen term://* lua set_terminal_keymaps()'
    end,
  },
}
