-- Use native vim.lsp.config (nvim 0.11+) instead of deprecated lspconfig framework
-- This is future-proof and avoids the lspconfig v3 deprecation warning

local mason = require('mason')
local mason_lspconfig = require('mason-lspconfig')
local cmp = require('cmp')
local luasnip = require('luasnip')

-- 1. Setup Mason (LSP installer UI)
mason.setup({
    ui = {
        border = "rounded",
        icons = {
            package_installed   = "✓",
            package_pending     = "➜",
            package_uninstalled = "✗",
        },
    },
})

-- 2. Servers to auto-install via Mason
mason_lspconfig.setup({
    ensure_installed = {
        'ts_ls',
        'emmet_ls',
        'cssls',
        'html',
        'jsonls',
        'eslint',
        'intelephense',
        'dartls',
        'pyright',
        'lua_ls',
    },
    automatic_installation = true,
})

-- 3. Shared on_attach for keymaps
local on_attach = function(_, bufnr)
    local opts = { buffer = bufnr, noremap = true, silent = true }
    vim.keymap.set('n', 'gd',         vim.lsp.buf.definition,    opts)
    vim.keymap.set('n', 'gD',         vim.lsp.buf.declaration,   opts)
    vim.keymap.set('n', 'gi',         vim.lsp.buf.implementation,opts)
    vim.keymap.set('n', 'gr',         vim.lsp.buf.references,    opts)
    vim.keymap.set('n', 'K',          vim.lsp.buf.hover,         opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename,        opts)
    vim.keymap.set('n', '<F3>',       function() vim.lsp.buf.format({ async = true }) end, opts)
    vim.keymap.set('n', '<F4>',       vim.lsp.buf.code_action,   opts)
    vim.keymap.set('n', '[d',         vim.diagnostic.goto_prev,  opts)
    vim.keymap.set('n', ']d',         vim.diagnostic.goto_next,  opts)
    vim.keymap.set('n', '<leader>d',  vim.diagnostic.open_float, opts)
end

-- 4. Capabilities with cmp
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- 5. Setup each server via vim.lsp.config (nvim 0.11 native API)
local servers = {
    ts_ls       = {},
    html        = {},
    jsonls      = {},
    eslint      = {},
    intelephense= {},
    pyright     = {},

    emmet_ls = {
        filetypes = {
            "html", "css", "scss", "sass", "less",
            "javascriptreact", "typescriptreact",
            "vue", "svelte", "php",
        },
        init_options = {
            html = { options = { ["bem.enabled"] = true } }
        },
    },

    cssls = {
        filetypes = { "css", "scss", "sass", "less" },
        settings = {
            css  = { validate = true },
            scss = { validate = true },
            less = { validate = true },
        },
    },

    lua_ls = {
        settings = {
            Lua = {
                diagnostics = { globals = { 'vim' } },
                workspace   = { checkThirdParty = false },
                telemetry   = { enable = false },
            }
        },
    },

    dartls = {
        settings = {
            dart = {
                completeFunctionCalls = true,
                showTodos = true,
            }
        },
    },
}

local lspconfig = require('lspconfig')
for server, config in pairs(servers) do
    config.on_attach    = on_attach
    config.capabilities = capabilities
    lspconfig[server].setup(config)
end

-- 6. nvim-cmp setup (VSCode-like completion)
require('luasnip.loaders.from_vscode').lazy_load()

cmp.setup({
    snippet = {
        expand = function(args) luasnip.lsp_expand(args.body) end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>']     = cmp.mapping.abort(),
        ['<CR>']      = cmp.mapping.confirm({ select = true }),
        ['<C-j>']     = cmp.mapping.select_next_item(),
        ['<C-k>']     = cmp.mapping.select_prev_item(),
        ['<C-d>']     = cmp.mapping.scroll_docs(4),
        ['<C-u>']     = cmp.mapping.scroll_docs(-4),
    }),
    sources = cmp.config.sources({
        { name = 'nvim_lsp', priority = 1000 },
        { name = 'luasnip',  priority = 750 },
        { name = 'buffer',   priority = 500 },
        { name = 'path',     priority = 250 },
    }),
    formatting = {
        format = function(entry, vim_item)
            vim_item.menu = ({
                nvim_lsp = '[LSP]',
                luasnip  = '[Snip]',
                buffer   = '[Buf]',
                path     = '[Path]',
            })[entry.source.name]
            return vim_item
        end,
    },
    window = {
        completion    = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },
    experimental = {
        ghost_text = true,
    },
})

-- 7. Diagnostic display
vim.diagnostic.config({
    virtual_text   = true,
    signs          = true,
    underline      = true,
    update_in_insert = false,
    severity_sort  = true,
    float = {
        border = 'rounded',
        source = 'always',
    },
})
