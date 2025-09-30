-- lua/plugins/comment.lua - Comment Toggling
-- Story 2.7: Implement Auto-Pairs and Quality-of-Life Features

return {
  "numToStr/Comment.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = {
    "JoosepAlviste/nvim-ts-context-commentstring", -- Contextual comment strings with treesitter
  },
  config = function()
    require("Comment").setup({
      -- Add comment string for context based on treesitter
      pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),

      -- LHS of toggle mappings in NORMAL mode
      toggler = {
        line = "gcc", -- Line-comment toggle keymap
        block = "gbc", -- Block-comment toggle keymap
      },

      -- LHS of operator-pending mappings in NORMAL and VISUAL mode
      opleader = {
        line = "gc", -- Line-comment keymap
        block = "gb", -- Block-comment keymap
      },

      -- LHS of extra mappings
      extra = {
        above = "gcO", -- Add comment on the line above
        below = "gco", -- Add comment on the line below
        eol = "gcA", -- Add comment at the end of line
      },

      -- Enable keybindings
      mappings = {
        basic = true, -- Operator-pending mapping (gcc, gbc, gc, gb)
        extra = true, -- Extra mapping (gco, gcO, gcA)
      },
    })
  end,
}