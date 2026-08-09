local mason_null_ls = require("mason-null-ls")
local null_ls = require("null-ls")

-- 1. Ensure Mason automatically installs prettier
mason_null_ls.setup({
  ensure_installed = { "prettier" },
  automatic_installation = true,
})

-- 2. Setup none-ls with format-on-save
null_ls.setup({
  sources = {
    null_ls.builtins.formatting.prettier,
  },
  on_attach = function(client, bufnr)
    if client.supports_method("textDocument/formatting") then
      local format_group = vim.api.nvim_create_augroup("LspFormatting", { clear = true })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = format_group,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ bufnr = bufnr })
        end,
      })
    end
  end,
})
