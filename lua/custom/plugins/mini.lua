return {
  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      -- Highlight the text under the cursor
      require('mini.cursorword').setup({})

      -- Session management
      require('mini.sessions').setup({})

      -- A starter screen (dashboard) showing ESAK
      require('mini.starter').setup({
        header = "███████╗███████╗ █████╗ ██╗  ██╗\n██╔════╝██╔════╝██╔══██╗██║ ██╔╝\n█████╗  ███████╗███████║█████╔╝\n██╔══╝  ╚════██║██╔══██║██╔═██╗\n███████╗███████║██║  ██║██║  ██╗\n╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝"
      })

      -- Tab management
      require('mini.tabline').setup({
        -- Whether to show file icons (requires 'mini.icons')
         show_icons = true,

         -- Where to show tabpage section in case of multiple vim tabpages.
         -- One of 'left', 'right', 'none'.
         tabpage_section = 'left',
      })

      -- Indentation scope visualizer
      require('mini.indentscope').setup({
        draw = {
          animation = require('mini.indentscope').gen_animation.none(),
        },
        symbol = '│',
      })
      -- TODO comment highlights and hex code highlights
      local hipatterns = require('mini.hipatterns')
      hipatterns.setup({
        highlighters = {
          -- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
          fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
          hack  = { pattern = '%f[%w]()HACK()%f[%W]',  group = 'MiniHipatternsHack'  },
          todo  = { pattern = '%f[%w]()TODO()%f[%W]',  group = 'MiniHipatternsTodo'  },
          note  = { pattern = '%f[%w]()NOTE()%f[%W]',  group = 'MiniHipatternsNote'  },

          -- Highlight hex color strings (`#rrggbb`) using that color
          hex_color = hipatterns.gen_highlighter.hex_color(),
        },
      })


      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
