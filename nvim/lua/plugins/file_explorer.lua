local function open_win_config_func()
    local scr_w = vim.opt.columns:get()
    local scr_h = vim.opt.lines:get()
    local tree_w = math.floor(scr_w * 80 / 100)
    local tree_h = math.floor(tree_w * scr_h / scr_w)
    return {
        border = "double",
        relative = "editor",
        width = tree_w,
        height = tree_h,
        col = (scr_w - tree_w) / 2,
        row = (scr_h - tree_h) / 2,
    }
end

return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        require("nvim-tree").setup({
            disable_netrw = true,
            view = {
                signcolumn = "yes",
                float = {
                    enable = true,
                    open_win_config = open_win_config_func,
                },
                cursorline = true,
            },
            modified = {
                enable = true,
            },
            renderer = {
                indent_width = 3,
                icons = {
                    show = {
                        hidden = true,
                    },
                    git_placement = "after",
                    bookmarks_placement = "after",
                    symlink_arrow = " -> ",
                    glyphs = {
                        folder = {
                            arrow_closed = " ",
                            arrow_open = " ",
                            default = "",
                            open = "",
                            empty = "",
                            empty_open = "",
                            symlink = "",
                            symlink_open = "",
                        },
                        default = "󱓻",
                        symlink = "󱓻",
                        bookmark = "",
                        modified = "",
                        hidden = "󱙝",
                        git = {
                            unstaged = "×",
                            staged = "",
                            unmerged = "󰧾",
                            untracked = "",
                            renamed = "",
                            deleted = "",
                            ignored = "∅",
                        },
                    },
                },
            },
            filters = {
                enable = true,
                git_ignored = false,
            },
            actions = {
                open_file = {
                    quit_on_open = true,
                    window_picker = {
                        enable = false,
                    }
                }
            },
            hijack_cursor = true,
            sync_root_with_cwd = true,
        })
    end,
}
