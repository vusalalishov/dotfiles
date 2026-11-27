return {
    "ibhagwan/fzf-lua",
    dependencies = {
        "nvim-tree/nvim-web-devicons", -- optional, for file icons
    },
    config = function()
        require("fzf-lua").setup({
            keymap = {
                builtin = {
                    ["<C-j>"] = "preview-down",
                    ["<C-k>"] = "preview-up",
                },
            },
        })
        -- Optional keybindings
        vim.keymap.set("n", "ff", "<cmd>FzfLua git_files<cr>", { desc = "Fzf: Find Files" })
        vim.keymap.set("n", "<C-g>", "<cmd>FzfLua live_grep<cr>", { desc = "Fzf: Project Search (ripgrep)" })
        vim.keymap.set("n", "<C-b>", "<cmd>FzfLua buffers<cr>", { desc = "Fzf: Project Search (ripgrep)" })
    end,
}
