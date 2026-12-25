vim.keymap.set({ 'n', 'v' }, 'gx', function()
    local dir = vim.b.netrw_curdir
    local file = vim.fn.getbufoneline(vim.api.nvim_get_current_buf(), vim.fn.getcurpos()[2])
    local absolute_path = dir .. '/' .. file
    if string.sub(absolute_path, string.len(absolute_path), string.len(absolute_path)) == "*" then
        absolute_path = string.sub(absolute_path, 1, string.len(absolute_path) - 1)
    end
    vim.ui.open(absolute_path)
end, { buffer = true, desc = 'Opens filepath or URI under cursor with the system handler' })
