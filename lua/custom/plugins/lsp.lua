-- ~/.config/nvim/lua/plugins/lsp.lua

-- 1️⃣ Setup Mason
require('mason').setup()

-- 2️⃣ Setup Mason-Lspconfig
require('mason-lspconfig').setup {
  ensure_installed = { 'ts_ls', 'lua_ls', 'html', 'cssls', 'jsonls' },
  automatic_installation = true,
}

-- 3️⃣ Default handler: attach all installed servers automatically
require('mason-lspconfig').setup_handlers {
  function(server_name)
    vim.lsp.config[server_name] = {}
  end,
}
