-- lua/custom/plugins/git.lua
return {
  -- Git signs in the gutter
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      current_line_blame = true,
      current_line_blame_opts = { delay = 400 },
    },
  },

  -- Full Git wrapper
  { 'tpope/vim-fugitive', cmd = { 'Git', 'G' } },

  -- Magit-like Git UI for Neovim
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim', -- required
      'sindrets/diffview.nvim', -- optional: for enhanced diffs
      'nvim-telescope/telescope.nvim', -- optional: fuzzy pickers
    },
    cmd = 'Neogit',
    keys = {
      {
        '<leader>gg',
        function()
          require('neogit').open()
        end,
        desc = 'Open Neogit',
      },
    },
    opts = {
      disable_commit_confirmation = true,
      integrations = {
        diffview = true, -- enable if you installed diffview.nvim
        telescope = true,
      },
    },
  },
}
