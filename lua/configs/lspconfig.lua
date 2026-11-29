require("nvchad.configs.lspconfig").defaults()

-- ts_ls: typescript-language-server (Mason), cubre .ts/.tsx/.js/.jsx
local servers = { "html", "cssls", "ts_ls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
