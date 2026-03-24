local builtin = require('telescope.builtin')
local telescope = require('telescope')

telescope.setup({
    defaults = {
        file_ignore_patterns = { "node_modules", ".git", "dist", "build", ".dart_tool", ".flutter-plugins" },
        layout_strategy = 'horizontal',
        layout_config = { preview_width = 0.55 },
        path_display = { "truncate" },
    },
    extensions = {
        fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
        }
    }
})

pcall(telescope.load_extension, 'fzf')

vim.keymap.set('n', '<leader>ff', builtin.find_files,  { desc = 'Find files' })
vim.keymap.set('n', '<C-p>',      builtin.git_files,   { desc = 'Git files' })
vim.keymap.set('n', '<leader>gg', function()
    builtin.grep_string({ search = vim.fn.input("Grep > ") })
end, { desc = 'Grep string' })
vim.keymap.set('n', '<leader>fb', builtin.buffers,     { desc = 'Find buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags,   { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fr', builtin.oldfiles,    { desc = 'Recent files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep,   { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'Diagnostics' })
