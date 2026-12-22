vim.pack.add { 'https://github.com/folke/snacks.nvim' }

require('snacks').setup {
  bigfile = { enabled = true },
  input = { enabled = true },
  explorer = { enabled = true },
  picker = {
    enabled = true,
    sources = {
      explorer = { layout = { layout = { position = 'right' } } },
    },
  },
  dashboard = {
    enabled = true,
    preset = {
      keys = {
        { icon = ' ', key = 'f', desc = 'Find File', action = function() Snacks.picker.files() end },
        { icon = ' ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
        { icon = ' ', key = 'g', desc = 'Find Text', action = function() Snacks.picker.grep() end },
        { icon = ' ', key = 'r', desc = 'Recent Files', action = function() Snacks.picker.recent() end },
        {
          icon = ' ',
          key = 'c',
          desc = 'Config',
          action = function() Snacks.picker.files { cwd = vim.fn.stdpath 'config' } end,
        },
        { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
      },
    },
    sections = {
      { section = 'header' },
      { section = 'keys', gap = 1, padding = 1 },
      { icon = ' ', title = 'Recent Files', section = 'recent_files', indent = 2, padding = 1 },
    },
  },
}

vim.keymap.set('n', '<leader>e', function() Snacks.explorer() end, { desc = 'Toggle file [E]xplorer' })
vim.keymap.set('n', '<leader>sf', function() Snacks.picker.files() end, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sg', function() Snacks.picker.grep() end, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sh', function() Snacks.picker.help() end, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader><leader>', function() Snacks.picker.buffers() end, { desc = 'Find open buffers' })
