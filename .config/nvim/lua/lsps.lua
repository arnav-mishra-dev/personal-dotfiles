vim.lsp.enable('lua_ls')
vim.lsp.enable('clangd')
vim.lsp.enable('rust_analyzer');
vim.lsp.enable('ruff')
vim.lsp.enable('basedpyright')
vim.lsp.enable('jdtls')

-- Merge capabilities with the default config from lsp/markdown_oxide.lua
local capabilities = vim.lsp.protocol.make_client_capabilities()
vim.lsp.config('markdown_oxide', {
    capabilities = vim.tbl_deep_extend(
        'force',
        capabilities,
        {
            workspace = {
                didChangeWatchedFiles = {
                    dynamicRegistration = true,
                },
            },
        }
    ),
})
vim.lsp.enable('markdown_oxide')

require('nvim-treesitter').install { 'lua', 'c', 'cpp', 'rust', 'python', 'java', 'markdown', 'markdown_inline' }
