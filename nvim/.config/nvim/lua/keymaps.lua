-- Clear highlights on search when pressing <Esc>
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Map <C-s> to save all to prevent muscle memory being annoying
vim.keymap.set({"n", "i"}, "<C-s>", "<Esc><cmd>wall<CR>")

-- Oil (file explorer)
vim.keymap.set("n", "<leader>o", "<cmd>Oil<CR>", { desc = "Open Oil (file explorer)" })

-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fr", builtin.resume, { desc = "Telescope resume" })

-- LSP
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local buf = args.buf
        vim.keymap.set("n", "K", vim.lsp.buf.hover, {buffer = buf, desc = "Show info"})
        vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, {buffer = buf, desc = "Signature help"})
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, {buffer = buf, desc = "Go to definition"})
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {buffer = buf, desc = "Go to declaration"})
        vim.keymap.set("n", "gr", vim.lsp.buf.references, {buffer = buf, desc = "Go to references"})
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_flat, {buffer = buf, desc = "Show diagnostics"})
        vim.keymap.set("n", "<leader>a", vim.lsp.buf.code_action, {buffer = buf, desc = "Recommended actions"})
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {buffer = buf, desc = "Rename symbol"})
    end,
})


-- .cpp <-> .h shortcut
vim.keymap.set("n", "<leader>ch", function()
    local current = vim.api.nvim_buf_get_name(0)
    local target = current:gsub("%.cpp$", ".h")
    if target == current then
        target = current:gsub("%.h$", ".cpp")
    end
    if target == current then
        vim.notify("File is not .cpp or .h", vim.logl.levels.WARN)
        return
    end
    vim.cmd("edit " .. target)
end, { desc = "Toggle between .cpp and .h" })
