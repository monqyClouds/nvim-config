return {
  -- mason was transferred to the mason-org organization
  "mason-org/mason.nvim",
  dependencies = {
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- import mason
    local mason = require("mason")

    -- import mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")

    local mason_tool_installer = require("mason-tool-installer")

    -- enable mason and configure icons
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    -- list of LSP servers for mason to install
    local servers = {
      "ts_ls",
      "html",
      "cssls",
      "lua_ls",
      "emmet_ls",
      "prismals",
      "pyright",
      "dockerls",
      "helm_ls",
      "jsonls",
      "sqlls",
      "gopls",
    }

    mason_lspconfig.setup({
      ensure_installed = servers,
      -- enabled servers are started via vim.lsp.enable(), picking up the
      -- vim.lsp.config() defs in lspconfig.lua. (setup_handlers was removed in
      -- mason-lspconfig v2.) Use an explicit allowlist rather than `true` so
      -- non-server tools that mason has installed (stylua, vim-language-server)
      -- are never auto-started as language servers.
      automatic_enable = servers,
    })

    mason_tool_installer.setup({
      ensure_installed = {
        "prettier", -- prettier formatter
        -- stylua is installed via `cargo install stylua`, not mason: the mason
        -- prebuilt binary requires a newer GLIBC than this host has (2.31)
        "eslint_d", -- js/ts linter
        "black", -- python formatter
        "isort", -- python import sorter
        "pylint", -- python linter
      },
    })
  end,
}
