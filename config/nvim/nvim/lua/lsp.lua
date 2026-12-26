---------------------
---- ENABLE LSP  ----
---------------------
vim.lsp.enable("lua_ls")
vim.lsp.enable("clangd")
vim.lsp.enable("neocmake")
vim.lsp.enable("basedpyright")
vim.lsp.config("jdtls", {
    root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, {
            "mvnw",
            "gradlew",
            "settings.gradle",
            "settings.gradle.kts",
            "build.xml",
            "pom.xml",
            "build.gradle",
            "build.gradle.kts",
            ".git",
        })
        on_dir(root or vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":p:h"))
    end,
})
vim.lsp.enable("jdtls")


vim.diagnostic.config({
    virtual_text = true, -- Shows the warning text right next to the code
    update_in_insert = false, -- Don't flash warnings while you are typing
    underline = true,    -- Underline the offending code
    float = {
        border = "rounded",
        source = true,
    }
})

