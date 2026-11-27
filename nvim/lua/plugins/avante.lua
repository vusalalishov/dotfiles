return {
    "yetone/avante.nvim",
    -- `make` builds the native bits; falls back to PowerShell on Windows.
    build = vim.fn.has("win32") ~= 0
        and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
        or "make",
    event = "VeryLazy",
    version = false, -- always use the latest commit (avoids a stale tagged release)
    -- <leader>a opens/closes the agent panel (sidebar).
    keys = {
        { "<leader>a", "<cmd>AvanteToggle<cr>", mode = "n", desc = "Avante: toggle agent panel" },
    },
    opts = {
        -- Drive the Claude Code CLI over ACP instead of hitting the API directly.
        provider = "claude-code",
        acp_providers = {
            ["claude-code"] = {
                -- Zed's actively-maintained bridge: `npm i -g @zed-industries/claude-code-acp`
                -- (avante's README still names the unmaintained `acp-claude-code`, which is
                -- broken against current @anthropic-ai/claude-code — don't use it).
                -- Auth is the logged-in Claude CLI session (run `claude /login`); no API key.
                command = "claude-code-acp",
                args = {},
                env = {
                    NODE_NO_WARNINGS = "1",
                },
            },
        },
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        -- already used elsewhere in this config; listed so lazy resolves load order
        "ibhagwan/fzf-lua",
        "nvim-tree/nvim-web-devicons",
        {
            -- renders the markdown in the Avante sidebar nicely
            "MeanderingProgrammer/render-markdown.nvim",
            opts = { file_types = { "Avante" } },
            ft = { "Avante" },
        },
    },
}
