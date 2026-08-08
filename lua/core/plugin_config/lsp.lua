require('mason').setup()

local capabilities = require('cmp_nvim_lsp').default_capabilities()

require('mason-lspconfig').setup({
  ensure_installed = { 'pyright', 'clangd', 'lua_ls', 'ts_ls', 'html', 'cssls', 'emmet_language_server' },
  handlers = {
    -- Default handler applies capabilities & enables all installed servers automatically
    function(server_name)
      vim.lsp.config[server_name] = {
        capabilities = capabilities,
      }
      vim.lsp.enable(server_name)
    end,
  },
})
