vim.api.nvim_exec(
	[[
  autocmd BufWritePre *.ts,*.tsx,*.js,*.jsx EslintFixAll
]],
	false
)

-- Create an autocommand group
vim.cmd([[
  augroup FormatOnSave
    autocmd!
    autocmd BufWritePost * :FormatWrite
  augroup END
]])

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = {"*.c", "*.cpp", "*.h", "*.hpp", "*.ino"},  -- Add more extensions if needed
    callback = function()

        -- Store cursor position
        local cursor_pos = vim.api.nvim_win_get_cursor(0)
        local line = cursor_pos[1]
        local col = cursor_pos[2]

        vim.cmd("silent! %!clang-format")

        --
        local buf = vim.api.nvim_get_current_buf()
        line = math.min(line, vim.api.nvim_buf_line_count(buf))
        local line_text = vim.api.nvim_buf_get_lines(buf, line - 1, line, false)[1]
        col = math.min(col, #(line_text or ""))

        -- Restore cursor position
        vim.api.nvim_win_set_cursor(0, {line, col})
    end,
})
