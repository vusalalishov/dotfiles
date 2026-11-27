vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>", { silent = true })
vim.keymap.set("n", "<C-s>", "<Cmd>wa<CR>", { silent = true })
vim.keymap.set("n", "<S-u>", "<Cmd>redo<CR>", { silent = true })

-- <leader>cp: copy current file's path relative to the project root (git root, else cwd)
vim.keymap.set("n", "<leader>cp", function()
    local file = vim.fn.expand("%:p")
    if file == "" then
        vim.notify("No file in current buffer", vim.log.levels.WARN)
        return
    end
    local dir = vim.fn.expand("%:p:h")
    local root = vim.fn.systemlist({ "git", "-C", dir, "rev-parse", "--show-toplevel" })[1]
    if vim.v.shell_error ~= 0 or not root or root == "" then
        root = vim.fn.getcwd()
    end
    local rel = file:sub(1, #root) == root and file:sub(#root + 2) or vim.fn.fnamemodify(file, ":.")
    vim.fn.setreg("*", rel)
    vim.notify("Copied: " .. rel)
end, { silent = true, desc = "Copy file path relative to project root" })
