require('dressing').setup({
    input = {
        default_prompt = "> ",
        win_options = { winblend = 0 },
    },
    select = {
        backend = { "telescope", "builtin" },
    },
})
