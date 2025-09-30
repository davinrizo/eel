-- lua/plugins/cmp.lua - Autocompletion Configuration
-- Story 2.3: Implement Autocompletion with nvim-cmp

return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter", -- Lazy-load in insert mode
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- LSP completion source
    "hrsh7th/cmp-buffer", -- Buffer words completion
    "hrsh7th/cmp-path", -- File path completion
    "hrsh7th/cmp-cmdline", -- Command line completion
    "L3MON4D3/LuaSnip", -- Snippet engine
    "saadparwaiz1/cmp_luasnip", -- Snippet completion source
    "rafamadriz/friendly-snippets", -- Preconfigured snippets
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    -- Load friendly-snippets
    require("luasnip.loaders.from_vscode").lazy_load()

    -- Check if a character before cursor is whitespace
    local has_words_before = function()
      local line, col = unpack(vim.api.nvim_win_get_cursor(0))
      return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
    end

    cmp.setup({
      -- Snippet engine configuration
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },

      -- Completion window appearance
      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },

      -- Keybindings
      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept selected item

        -- Tab/Shift-Tab to navigate completion menu and jump between snippet placeholders
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          elseif has_words_before() then
            cmp.complete()
          else
            fallback()
          end
        end, { "i", "s" }),

        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
      }),

      -- Completion sources (order determines priority)
      sources = cmp.config.sources({
        { name = "nvim_lsp", priority = 1000 }, -- LSP completions (highest priority)
        { name = "luasnip", priority = 750 }, -- Snippets
        { name = "path", priority = 500 }, -- File paths
      }, {
        { name = "buffer", priority = 250, keyword_length = 3 }, -- Buffer words (lower priority, min 3 chars)
      }),

      -- Formatting (show source and kind icons)
      formatting = {
        fields = { "kind", "abbr", "menu" },
        format = function(entry, vim_item)
          -- Kind icons
          local kind_icons = {
            Text = "",
            Method = "󰆧",
            Function = "󰊕",
            Constructor = "",
            Field = "󰇽",
            Variable = "󰂡",
            Class = "󰠱",
            Interface = "",
            Module = "",
            Property = "󰜢",
            Unit = "",
            Value = "󰎠",
            Enum = "",
            Keyword = "󰌋",
            Snippet = "",
            Color = "󰏘",
            File = "󰈙",
            Reference = "",
            Folder = "󰉋",
            EnumMember = "",
            Constant = "󰏿",
            Struct = "",
            Event = "",
            Operator = "󰆕",
            TypeParameter = "󰅲",
          }

          -- Set icon
          vim_item.kind = string.format("%s %s", kind_icons[vim_item.kind], vim_item.kind)

          -- Set source name
          vim_item.menu = ({
            nvim_lsp = "[LSP]",
            luasnip = "[Snippet]",
            buffer = "[Buffer]",
            path = "[Path]",
          })[entry.source.name]

          return vim_item
        end,
      },

      -- Performance optimizations
      performance = {
        debounce = 60, -- Debounce completion requests (ms)
        throttle = 30, -- Throttle completion requests (ms)
        fetching_timeout = 500, -- Timeout for fetching completion items
      },

      -- Experimental features
      experimental = {
        ghost_text = false, -- Don't show ghost text (can be distracting)
      },
    })

    -- Command line completion
    cmp.setup.cmdline(":", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({
        { name = "path" },
      }, {
        { name = "cmdline" },
      }),
    })

    -- Search completion
    cmp.setup.cmdline("/", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = {
        { name = "buffer" },
      },
    })

    -- Update LSP capabilities to support completion (integrate with lspconfig)
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Update lspconfig with new capabilities (this will be used by servers in lspconfig.lua)
    -- Note: This needs to be available before servers are set up, so it's defined here
    vim.g.cmp_capabilities = capabilities
  end,
}