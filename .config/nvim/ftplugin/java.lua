local jdtls = require("jdtls")

local root_markers = {
    ".git",
    "mvnw",
    "gradlew",
    "pom.xml",
    "build.gradle",
    "build.gradle.kts",
    "settings.gradle",
    "settings.gradle.kts",
}

local root_dir = require("jdtls.setup").find_root(root_markers)

if not root_dir then
    return
end

local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")

local config = {
    cmd = {
        vim.fn.stdpath("data") .. "/mason/bin/jdtls",
    },

    root_dir = root_dir,

    capabilities = require("cmp_nvim_lsp").default_capabilities(),

    settings = {
        java = {
            configuration = {
                updateBuildConfiguration = "interactive",
            },
        },
    },

    init_options = {
        bundles = {},
    },
}

config.cmd = vim.list_extend(config.cmd, {
    "-data",
    vim.fn.stdpath("cache") .. "/jdtls/" .. project_name,
})

jdtls.start_or_attach(config)
