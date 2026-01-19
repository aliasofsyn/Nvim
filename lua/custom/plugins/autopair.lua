-- lua/custom/plugins/autopairs.lua
return {
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter', -- load when you start typing
    config = function()
      local npairs = require 'nvim-autopairs'

      npairs.setup {
        -- Use Treesitter to be smarter about where to add pairs
        check_ts = true,
        -- Don't enable in these filetypes (optional)
        disable_filetype = { 'TelescopePrompt', 'spectre_panel' },

        -- This is the behavior you asked for:
        -- when there's already a closing symbol, typing it just moves over it
        -- (this is nvim-autopairs' default, but keeping config explicit is nice)
        enable_check_bracket_line = true, -- don't insert extra ) if one exists on the line
        ignored_next_char = '[%w%.]', -- ignore alphanumeric and dot after cursor
      }

      -- OPTIONAL: if later you want integration with your completion (blink.cmp),
      -- we can add a small extra hook, but it's not required for the basic behavior.
    end,
  },
}
