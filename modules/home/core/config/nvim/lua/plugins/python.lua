return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            ty = { mason = false },
            pyright = { mason = false, enabled = false },
            pyrefly = { mason = false, enabled = false },
            ruff = {
                mason = false,
                enabled = false,
            },
        },
    },
}
