return {
  {
    'lervag/vimtex',
    ft = { 'tex', 'pdf' },
    config = function()
      vim.g.vimtex_view_method = 'zathura' -- change to "evince" if needed
    end,
  },
}
