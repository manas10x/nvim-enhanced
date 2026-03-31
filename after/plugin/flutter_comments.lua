local ok, flutter = pcall(require, "flutter-tools")
if not ok then return end

flutter.setup({
  closing_tags = {
    highlight = "Comment",
    prefix = "// ",
    enabled = true,
  },
})

-- Only apply these keymaps in Dart/Flutter files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "dart",
  callback = function()
    local opts = { buffer = true, silent = true }

    -- Wrap with widget (Column, Row, Container, etc.) via LSP code actions
    vim.keymap.set("n", "<leader>cw", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, {
      desc = "Wrap with widget (code action)",
    }))

    -- Jump to the closing bracket of the current widget
    vim.keymap.set("n", "<leader>je", function()
      local line = vim.api.nvim_get_current_line()
      local col = vim.api.nvim_win_get_cursor(0)[2] + 1
      local char = line:sub(col, col)

      -- If already on a bracket, jump directly
      if char == "(" or char == "{" or char == "[" then
        vim.cmd("normal! %")
      else
        -- Otherwise find the next opening bracket on this line and jump to its close
        local next_bracket = line:find("[({[]", col)
        if next_bracket then
          vim.api.nvim_win_set_cursor(0, { vim.api.nvim_win_get_cursor(0)[1], next_bracket - 1 })
          vim.cmd("normal! %")
        end
      end
    end, vim.tbl_extend("force", opts, {
      desc = "Jump to end of widget",
    }))
  end,
})
