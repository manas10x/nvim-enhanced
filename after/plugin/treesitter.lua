require 'nvim-treesitter.install'.compilers = { "zig", "gcc", "clang" }

require('nvim-treesitter.configs').setup({
    ensure_installed = {
        -- Web
        "html", "css", "scss",
        "javascript", "typescript", "tsx",
        "vue", "svelte",
        "json", "jsonc", "yaml",

        -- PHP
        "php", "phpdoc",

        -- Dart / Flutter
        "dart",

        -- Backend / General
        "python", "lua", "bash",
        "markdown", "markdown_inline",
        "c", "regex", "vim", "vimdoc",
    },
    sync_install = false,
    auto_install = true,
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
    indent = {
        enable = true,
    },
    incremental_selection = {
        enable = true,
        keymaps = {
            init_selection    = "<C-space>",
            node_incremental  = "<C-space>",
            scope_incremental = "<C-s>",
            node_decremental  = "<M-space>",
        },
    },
})

-- Treesitter context (shows function/class at top while scrolling)
require('treesitter-context').setup({
    enable = true,
    max_lines = 3,
})
