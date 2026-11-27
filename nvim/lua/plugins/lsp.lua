local on_attach = function(client, bufnr)
    local opts = { buffer = bufnr, remap = false }

    local fzf = require("fzf-lua")

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to Definition" }))
    vim.keymap.set("n", "<C-r>", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "LSP Rename" }))
    vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "LSP Hover" }))
    vim.keymap.set(
        "n",
        "gi",
        vim.lsp.buf.implementation,
        vim.tbl_extend("force", opts, { desc = "Go to Implementation" })
    )
    vim.keymap.set("n", "gr", fzf.lsp_references, vim.tbl_extend("force", opts, { desc = "Go to References" }))
    vim.keymap.set(
        "n",
        "<leader>e",
        vim.diagnostic.open_float,
        vim.tbl_extend("force", opts, { desc = "Show Diagnostics" })
    )
    vim.keymap.set("n", "<C-d>", fzf.lsp_document_symbols, vim.tbl_extend("force", opts, { desc = "Document Symbols" }))
end

return {
  "neovim/nvim-lspconfig",
  config = function()
    local capabilities = vim.g.cmp_capabilities or vim.lsp.protocol.make_client_capabilities()
    local config = {
      on_attach = on_attach,
      capabilities = capabilities,
    }

    vim.lsp.config("pyright", config)
    -- vim.lsp.config("pyrefly", config)
    vim.lsp.config("typos_lsp", config)
    vim.lsp.config("ts_ls", config)
    vim.lsp.config("gopls", config)
    vim.lsp.config("nixd", config)
    vim.lsp.config("terraformls", config)
    vim.lsp.config("dartls", config)
    vim.lsp.enable({
        -- "pyrefly", 
        "pyright", 
        "typos_lsp", 
        "ts_ls", 
        "gopls", 
        "nixd", 
        "terraformls", 
        "dartls",
    })

  end,
}
