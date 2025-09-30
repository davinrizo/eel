-- lua/plugins/treesitter.lua - Tree-sitter Syntax Highlighting
-- Story 2.1: Configure Tree-sitter for Syntax Highlighting

return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" }, -- Lazy-load on buffer open
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects", -- Enhanced text objects
  },
  config = function()
    require("nvim-treesitter.configs").setup({
      -- Install parsers for these languages
      ensure_installed = {
        "typescript",
        "tsx",
        "javascript",
        "jsdoc",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "html",
        "css",
        "bash",
        "vim",
        "vimdoc",
        "query",
      },

      -- Install parsers synchronously (only applied to `ensure_installed`)
      sync_install = false,

      -- Automatically install missing parsers when entering buffer
      auto_install = true,

      -- Highlighting configuration
      highlight = {
        enable = true,
        -- Disable for large files (performance optimization)
        disable = function(lang, buf)
          local max_filesize = 100 * 1024 -- 100 KB
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > max_filesize then
            return true
          end
        end,
        additional_vim_regex_highlighting = false, -- Disable vim regex highlighting for performance
      },

      -- Incremental selection based on tree-sitter
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<CR>",
          node_incremental = "<CR>",
          scope_incremental = "<S-CR>",
          node_decremental = "<BS>",
        },
      },

      -- Indentation based on tree-sitter
      indent = {
        enable = true,
        -- Disable for languages where tree-sitter indentation is problematic
        disable = { "python", "yaml" },
      },

      -- Enhanced text objects
      textobjects = {
        select = {
          enable = true,
          lookahead = true, -- Automatically jump forward to textobj
          keymaps = {
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
          },
        },
        move = {
          enable = true,
          set_jumps = true, -- Add jumps to jumplist
          goto_next_start = {
            ["]f"] = "@function.outer",
            ["]c"] = "@class.outer",
          },
          goto_previous_start = {
            ["[f"] = "@function.outer",
            ["[c"] = "@class.outer",
          },
        },
      },
    })

    -- Folding using tree-sitter
    vim.opt.foldmethod = "expr"
    vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
    vim.opt.foldenable = false -- Don't fold by default
  end,
}