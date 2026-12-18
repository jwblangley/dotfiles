-- Clear search highlights and floating windows when pressing <Esc>
vim.keymap.set("n", "<Esc>", function()
    vim.cmd.nohlsearch()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        -- `relative` identifies floating windows
        if vim.api.nvim_win_get_config(win).relative ~= "" then
            vim.api.nvim_win_close(win, false)
        end
    end
end
)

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

-- Git signs
local gitsigns = require("gitsigns")
vim.keymap.set("n", "<leader>gj", function() gitsigns.nav_hunk("next") end, { desc = "Go to next git hunk" })
vim.keymap.set("n", "<leader>gk", function() gitsigns.nav_hunk("prev") end, { desc = "Go to previous git hunk" })
vim.keymap.set("n", "<leader>ga", gitsigns.stage_hunk, { desc = "Stage (add)/Unstage git hunk" })
vim.keymap.set("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset git hunk" })
vim.keymap.set("x", "<leader>ga", function() gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Stage (add) selected lines" })
vim.keymap.set("n", "<leader>gp", gitsigns.preview_hunk, { desc = "Preview a git hunk" })
vim.keymap.set("n", "<leader>gb", gitsigns.blame_line, { desc = "Preview git blame for current line" })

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
