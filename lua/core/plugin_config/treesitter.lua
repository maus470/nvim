require'nvim-treesitter.config'.setup {
  ensure_installed = { "cpp", "lua", "python", "css", "html", "javascript", "typescript" },

  sync_install = false,
  auto_install = true,
  highlight = { enable = true },
  indent = { enable = true },
}
