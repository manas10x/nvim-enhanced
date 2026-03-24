local null_ls = require("null-ls")

-- eslint_d is under 'diagnostics', not a top-level field
-- Also guard each source so missing tools don't crash nvim

local sources = {}

-- Prettier (JS/TS/HTML/CSS/SCSS/PHP etc.)
local ok_prettier = pcall(function()
    table.insert(sources, null_ls.builtins.formatting.prettier.with({
        filetypes = {
            "javascript", "javascriptreact",
            "typescript", "typescriptreact",
            "html", "css", "scss", "sass", "less",
            "json", "jsonc", "yaml", "markdown",
            "vue", "svelte", "php",
        },
        prefer_local = "node_modules/.bin",
    }))
end)
if not ok_prettier then vim.notify("none-ls: prettier not available", vim.log.levels.WARN) end

-- ESLint diagnostics (needs eslint_d installed: npm i -g eslint_d)
local ok_eslint = pcall(function()
    table.insert(sources, null_ls.builtins.diagnostics.eslint_d.with({
        prefer_local = "node_modules/.bin",
        condition = function(utils)
            return utils.root_has_file({
                ".eslintrc", ".eslintrc.js", ".eslintrc.json",
                ".eslintrc.cjs", "eslint.config.js", "eslint.config.mjs"
            })
        end,
    }))
end)
if not ok_eslint then vim.notify("none-ls: eslint_d not available (install with: npm i -g eslint_d)", vim.log.levels.WARN) end

-- PHP CS Fixer (needs php-cs-fixer installed)
local ok_php = pcall(function()
    table.insert(sources, null_ls.builtins.formatting.phpcsfixer.with({
        condition = function(utils)
            return utils.root_has_file({ ".php-cs-fixer.php", ".php-cs-fixer.dist.php" })
        end,
    }))
end)
if not ok_php then vim.notify("none-ls: php-cs-fixer not available", vim.log.levels.WARN) end

-- Dart format
local ok_dart = pcall(function()
    table.insert(sources, null_ls.builtins.formatting.dart_format)
end)
if not ok_dart then vim.notify("none-ls: dart not available", vim.log.levels.WARN) end

-- Stylua (Lua formatter)
local ok_stylua = pcall(function()
    table.insert(sources, null_ls.builtins.formatting.stylua.with({
        condition = function(utils)
            return utils.root_has_file({ "stylua.toml", ".stylua.toml" })
        end,
    }))
end)
if not ok_stylua then vim.notify("none-ls: stylua not available", vim.log.levels.WARN) end

null_ls.setup({
    sources = sources,
    on_attach = function(client, bufnr)
        if client.supports_method("textDocument/formatting") then
            local augroup = vim.api.nvim_create_augroup("LspFormatting_" .. bufnr, { clear = true })
            vim.api.nvim_create_autocmd("BufWritePre", {
                group = augroup,
                buffer = bufnr,
                callback = function()
                    vim.lsp.buf.format({
                        bufnr = bufnr,
                        filter = function(c)
                            return c.name == "null-ls"
                        end,
                    })
                end,
            })
        end
    end,
})
