vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('mini.statusline').setup()

local miniclue = require 'mini.clue'
miniclue.setup {
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = 'z' },
    { mode = 'n', keys = '<C-w>' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
  },
  clues = {
    { mode = 'n', keys = '<Leader>s', desc = '+Search' },
    miniclue.gen_clues.g(),
    miniclue.gen_clues.z(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.square_brackets(),
  },
  window = { delay = 200 },
}
