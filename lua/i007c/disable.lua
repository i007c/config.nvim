vim.api.nvim_create_autocmd("BufReadPre", {
    -- pattern = "*.json",
    callback = function(args)
        local size = vim.fn.getfsize(args.file)
        if size > 2 * 1024 * 1024 then
            vim.cmd("syntax off")
            vim.b.large_file = true
            vim.opt_local.undofile = false
            vim.opt_local.undolevels = -1
            vim.opt_local.swapfile = false
            vim.b.cmp_disabled = true
        else
            vim.cmd("syntax on")
        end
    end,
})

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        if vim.b.large_file then
            vim.b.cmp_disabled = true
        end
    end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        if vim.b.large_file then
            pcall(vim.treesitter.stop)
        end
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        if vim.b.large_file then
            vim.lsp.buf_detach_client(args.buf, args.data.client_id)
        end
    end,
})
