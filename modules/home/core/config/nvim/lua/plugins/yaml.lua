return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            yamlls = {
                settings = {
                    redhat = { telemetry = { enabled = false } },
                    yaml = {
                        keyOrdering = false,
                        format = {
                            enable = true,
                            singleQuote = true,
                        },
                        validate = true,
                    },
                },
            },
        },
    },
}
