local ok, npairs = pcall(require, 'nvim-autopairs')
if not ok then return end

npairs.setup({
    check_ts = true,       -- use treesitter for smarter pairing
    ts_config = {
        lua        = { 'string' },
        javascript = { 'template_string' },
        java       = false,
    },
    disable_filetype = { "TelescopePrompt" },
    fast_wrap = {
        map = '<M-e>',
        chars = { '{', '[', '(', '"', "'" },
        pattern = [=[[%'%"%>%]%)%}%,]]=],
        end_key = '$',
        keys = 'qwertyuiopzxcvbnmasdfghjkl',
        check_comma = true,
        highlight = 'Search',
    },
})

-- Integrate with nvim-cmp so Enter works correctly
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
local cmp = require('cmp')
cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
