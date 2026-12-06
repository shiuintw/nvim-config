-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  default_component_configs = {
    git_status = {
      symbols = {
        -- The defaults (✚ and ✖) are not in JetBrains Mono Nerd Font, so Windows Terminal draws
        -- them from a fallback emoji font and they come out broken. Use Nerd Font glyphs instead.
        added = '\u{f457}', -- nf-oct-diff_added
        deleted = '\u{f458}', -- nf-oct-diff_removed
        -- The default unstaged symbol is an empty checkbox (nf-md-checkbox_blank_outline), which
        -- looks just like the box a terminal draws for a missing glyph. Use a pencil instead.
        unstaged = '\u{f448}', -- nf-oct-pencil
      },
    },
  },
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}
