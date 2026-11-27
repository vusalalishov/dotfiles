-- Format-on-save.
--
-- Map a `filetype` to a shell command. On every `:write`, the buffer is piped
-- through that command (stdin -> stdout) and replaced with the formatted output.
--
-- The command MUST read the file content from stdin and print the formatted
-- result to stdout (i.e. behave as a filter). Use the `{file}` placeholder for
-- formatters that need the path to pick a parser (e.g. prettier).
--
-- If a formatter's binary isn't installed it's skipped (warned once); if it
-- exits non-zero the buffer is left untouched and the error is shown.
local formatters = {
    lua = "stylua -",
    go = "gofmt",
    python = "ruff format -",
    terraform = "terraform fmt -",
    nix = "nixfmt",
    c = "clang-format",
    json = "prettier --stdin-filepath {file}",
    typescript = "prettier --stdin-filepath {file}",
    typescriptreact = "prettier --stdin-filepath {file}",
    javascript = "prettier --stdin-filepath {file}",
    javascriptreact = "prettier --stdin-filepath {file}",
}

local notified = {}
local function warn_once(key, msg, level)
    if notified[key] then
        return
    end
    notified[key] = true
    vim.notify(msg, level)
end

local function format_buffer(bufnr)
    local cmd = formatters[vim.bo[bufnr].filetype]
    if not cmd then
        return
    end

    -- expand {file} -> shell-escaped absolute path of the buffer
    cmd = cmd:gsub("{file}", vim.fn.shellescape(vim.api.nvim_buf_get_name(bufnr)))

    -- skip silently-ish if the formatter isn't installed
    local bin = cmd:match("^%s*(%S+)")
    if vim.fn.executable(bin) ~= 1 then
        warn_once(bin, ("format: '%s' not found, skipping"):format(bin), vim.log.levels.WARN)
        return
    end

    local input = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    local output = vim.fn.systemlist(cmd, input)

    if vim.v.shell_error ~= 0 then
        vim.notify(
            ("format: %s exited %d\n%s"):format(bin, vim.v.shell_error, table.concat(output, "\n")),
            vim.log.levels.ERROR
        )
        return
    end

    -- a formatter that produced nothing almost certainly errored; don't wipe the file
    if #output == 0 then
        return
    end

    -- skip the buffer rewrite (and its undo entry) when nothing changed
    if vim.deep_equal(input, output) then
        return
    end

    local view = vim.fn.winsaveview()
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, output)
    vim.fn.winrestview(view)
end

vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true }),
    callback = function(args)
        format_buffer(args.buf)
    end,
})
