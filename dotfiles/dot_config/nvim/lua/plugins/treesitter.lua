vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('user-treesitter-update', { clear = true }),
  callback = function(ev)
    if ev.data.spec.name ~= 'nvim-treesitter' or ev.data.kind ~= 'update' then return end
    if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
    vim.cmd 'TSUpdate'
  end,
})

vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' } }

require('nvim-treesitter').install {
  'bash', 'c', 'css', 'diff', 'fish', 'go', 'html', 'javascript', 'json', 'lua', 'luadoc',
  'markdown', 'markdown_inline', 'python', 'query', 'toml', 'tsx', 'typescript', 'vim',
  'vimdoc', 'yaml',
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('user-treesitter-start', { clear = true }),
  callback = function(ev)
    if not pcall(vim.treesitter.start, ev.buf) then return end
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
