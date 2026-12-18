return {
  -- LSP configuration and autocomplete in the same file
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim", -- Mason for installing LSP servers
      "williamboman/mason-lspconfig.nvim", -- Bridge between Mason and LSP config
    },
    config = function()
      local lspconfig = require("lspconfig")
      local mason_lspconfig = require("mason-lspconfig")

      -- Ensure the following LSP servers are installed (jdtls disabled in favor of intellij-lsp.nvim)
      mason_lspconfig.setup({
        ensure_installed = { "pyright", "bashls", "sumneko_lua", "yamlls", "jsonls" },
      })

      -- LSP settings for each server
      local ok_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
      local capabilities = ok_cmp and cmp_nvim_lsp.default_capabilities()
        or vim.lsp.protocol.make_client_capabilities()
      local servers = { "pyright", "bashls", "sumneko_lua", "yamlls", "jsonls" }
      for _, server in ipairs(servers) do
        if lspconfig[server] and type(lspconfig[server].setup) == "function" then
          lspconfig[server].setup({
            capabilities = capabilities,
          })
        end
      end
    end,
  },

  -- Autocompletion configuration
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", -- LSP source for nvim-cmp
      "hrsh7th/cmp-buffer", -- Buffer completions
      "hrsh7th/cmp-path", -- File path completions
      "hrsh7th/cmp-cmdline", -- Command line completions
      "saadparwaiz1/cmp_luasnip", -- Snippet completions
      "L3MON4D3/LuaSnip", -- Snippet engine
      "rafamadriz/friendly-snippets", -- A collection of snippets
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept selected item
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      })

      -- Setup for `/` and `?` in command-line mode
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "buffer" },
        },
      })

      -- Setup for `:` in command-line mode
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({
          { name = "path" },
        }, {
          { name = "cmdline" },
        }),
      })
    end,
  },
}
