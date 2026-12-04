vim.o.ut = 500
local g = vim.api.nvim_create_augroup("typst-ft", { clear = false })
vim.api.nvim_create_autocmd("FileType", {
    group = g,
    pattern = "typst",
    callback = function(ev)
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            group = g,
            buf = ev.buf,
            callback = function() vim.cmd.update() end,
        })
    end,
})
