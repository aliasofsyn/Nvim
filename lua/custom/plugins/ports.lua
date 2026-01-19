-- lua/custom/plugins/ports.lua
return {
  -- Telescope itself (only needed if you don't already have it)
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
  },

  -- Telescope Ports extension
  {
    'LinArcX/telescope-ports.nvim',
    dependencies = { 'nvim-telescope/telescope.nvim' },
    config = function()
      local telescope = require 'telescope'
      telescope.load_extension 'ports'
    end,
    keys = {
      -- Open the ports picker
      { '<leader>op', '<cmd>Telescope ports<cr>', desc = 'Open ports (listening)' },
    },
  },
}
