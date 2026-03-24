require('CopilotChat').setup({
    window = {
        layout = 'vertical',
        width = 0.35,
        position = 'right',
        border = 'rounded',
    },
    show_help = false,
    auto_follow_cursor = true,
    clear_chat_on_new_prompt = false,
})

-- Keymaps
vim.keymap.set({ 'n', 'v' }, '<leader>cc', '<cmd>CopilotChatToggle<CR>', { desc = 'Toggle Copilot Chat' })
vim.keymap.set({ 'n', 'v' }, '<leader>ce', '<cmd>CopilotChatExplain<CR>', { desc = 'Explain code' })
vim.keymap.set({ 'n', 'v' }, '<leader>cf', '<cmd>CopilotChatFix<CR>', { desc = 'Fix code' })
vim.keymap.set({ 'n', 'v' }, '<leader>cr', '<cmd>CopilotChatReview<CR>', { desc = 'Review code' })
vim.keymap.set({ 'n', 'v' }, '<leader>ct', '<cmd>CopilotChatTests<CR>', { desc = 'Generate tests' })
vim.keymap.set('n', '<leader>cq', function()
    local input = vim.fn.input('Quick Chat: ')
    if input ~= '' then
        require('CopilotChat').ask(input, { selection = require('CopilotChat.select').buffer })
    end
end, { desc = 'Quick chat' })
