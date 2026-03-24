vim.g.mapleader = '\\'

-- File tree (nvim-tree instead of netrw)
vim.keymap.set("n", "<leader>f", "<cmd>NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>F", "<cmd>NvimTreeFindFile<CR>", { noremap = true, silent = true })

-- Move code blocks up/down in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '>-2<CR>gv=gv")
vim.keymap.set("x", "<leader>p", "\"_dP")

-- Escape
vim.keymap.set("i", "jj", "<Esc>", { noremap = true, silent = true })

-- End / beginning of line
vim.keymap.set("n", "<C-d>", "$", { noremap = true, silent = true })
vim.keymap.set("n", "<C-f>", "_", { noremap = true, silent = true })

-- Yank to system clipboard
vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")

-- Format buffer
vim.keymap.set("n", "<leader>c", function()
    vim.lsp.buf.format({ async = true })
end, { noremap = true, silent = true })
vim.keymap.set('n', '<F3>', function() vim.lsp.buf.format({ async = true }) end, { noremap = true, silent = true })

-- Search & replace current word
vim.keymap.set("n", "<leader>s", [[:%s/\<<c-r><c-w>\>/<c-r><c-w>/gi<left><left><left>]])

-- Buffer navigation
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>x", "<cmd>bd<CR>", { noremap = true, silent = true })

-- Split navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true, silent = true })

-- Trouble diagnostics panel
vim.keymap.set("n", "<leader>tt", "<cmd>TroubleToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>tw", "<cmd>TroubleToggle workspace_diagnostics<CR>", { noremap = true, silent = true })

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { noremap = true, silent = true })
vim.keymap.set("v", ">", ">gv", { noremap = true, silent = true })

-- Keep cursor centered when scrolling
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })
vim.keymap.set("n", "n", "nzzzv", { noremap = true, silent = true })
vim.keymap.set("n", "N", "Nzzzv", { noremap = true, silent = true })
