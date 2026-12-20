vim.pack.add { 'https://github.com/nvim-tree/nvim-tree.lua' }

require('nvim-tree').setup {
  view = { width = 28, side = 'right' },
  renderer = {
    group_empty = true,
    icons = {
      show = {
        file = vim.g.have_nerd_font,
        folder = vim.g.have_nerd_font,
      },
    },
  },
  update_focused_file = {
    enable = true,
  },
}

vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle file [E]xplorer' })
