return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
        "Hoffs/omnisharp-extended-lsp.nvim"
    },
    opts = {
        ensure_installed = { "lua_ls", "gopls", "clangd", "omnisharp" }
    },
    config = function()
        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())



        require("fidget").setup({})
        require("mason").setup()
        
        require("mason-lspconfig").setup()

        vim.lsp.config('lua_ls', {
            settings = {
                  Lua = {
                       runtime = { version = "Lua 5.1" },
                       diagnostics = {
                       globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
                     }
                  }
            }
        })

        vim.lsp.config('gopls', {
            settings = {
                codelense = {
                    tidy = true -- Adds 'tidy' lens to auto-clean unused imports
                }
            }
        })

        vim.lsp.config('omnisharp', {
            settings = {
                enable_import_completion = true,
                enable_roslyn_analyzers = true,
                organize_imports_on_format = true,
                -- handlers = {
                --   ["textDocument/definition"] = require('omnisharp_extended').definition_handler,
                --   ["textDocument/typeDefinition"] = require('omnisharp_extended').type_definition_handler,
                --   ["textDocument/references"] = require('omnisharp_extended').references_handler,
                --   ["textDocument/implementation"] = require('omnisharp_extended').implementation_handler,
                -- },
            }
        })

        local cmp_select = { behavior = cmp.SelectBehavior.Select }

        cmp.setup({
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
                ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
                ['<CR>'] = cmp.mapping.confirm({ select = true }),
                ["<C-Space>"] = cmp.mapping.complete(),
            }),
            sources = cmp.config.sources({
                { name = 'nvim_lsp' },
                { name = 'luasnip' }, -- For luasnip users.
            }, {
                { name = 'buffer' },
            })
        })

        vim.diagnostic.config({
            -- update_in_insert = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end
}
