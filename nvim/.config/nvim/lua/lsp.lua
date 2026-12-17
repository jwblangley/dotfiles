-- Python: pyright
vim.lsp.config("pyright", {
    cmd = {"pyright-langserver", "--stdio"},
    filetypes = {"python"},
})
vim.lsp.enable("pyright")
if vim.fn.executable("pyright-langserver") == 0 then
    vim.defer_fn(function()
        vim.notify("LSP: pyright-langserver not found", vim.log.levels.WARN)
    end, 0)
end

