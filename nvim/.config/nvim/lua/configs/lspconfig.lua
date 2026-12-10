require("nvchad.configs.lspconfig").defaults()

-- Elixir: expert (installed via :MasonInstall expert). elixirls left out so the two don't double up.
local servers = { "html", "cssls", "expert" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
