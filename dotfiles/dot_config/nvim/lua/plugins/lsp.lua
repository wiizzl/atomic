vim.pack.add {
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
}

require('mason').setup()

require('mason-tool-installer').setup {
  ensure_installed = {
    'lua-language-server',
    'stylua',
    'bash-language-server',
    'shellcheck',
    'shfmt',
    'tombi',
    'json-lsp',
    'yaml-language-server',
    'marksman',
    'vtsls',
    'prettier',
    'gopls',
    'gofumpt',
    'goimports',
    'basedpyright',
    'ruff',
  },
}

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
        path = { 'lua/?.lua', 'lua/?/init.lua' },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.fnamemodify(vim.api.nvim_get_runtime_file('lua/mini', false)[1], ':h:h'),
        },
      },
    },
  },
})

vim.lsp.enable {
  'lua_ls',
  'bashls',
  'tombi',
  'jsonls',
  'yamlls',
  'marksman',
  'vtsls',
  'gopls',
  'basedpyright',
  'ruff',
}

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user-lsp-attach', { clear = true }),
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client.name == 'ruff' then
      client.server_capabilities.hoverProvider = false
    end
    if client:supports_method 'textDocument/completion' then
      vim.lsp.completion.enable(true, client.id, ev.buf)
    end
  end,
})
