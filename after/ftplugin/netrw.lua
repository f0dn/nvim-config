vim.keymap.set({ 'n', 'v' }, 'gx', function()
    local dir = vim.b.netrw_curdir
    local file = vim.fn.getbufoneline(vim.api.nvim_get_current_buf(), vim.fn.getcurpos()[2])
    local absolute_path = dir .. '/' .. file
    vim.ui.open(absolute_path)
end, { buffer = true, desc = 'Opens filepath or URI under cursor with the system handler' })
