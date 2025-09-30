-- lua/plugins/autopairs.lua - Auto-Pairs Configuration
-- Story 2.7: Implement Auto-Pairs and Quality-of-Life Features

return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    local autopairs = require("nvim-autopairs")
    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp = require("cmp")

    autopairs.setup({
      check_ts = true, -- Use treesitter to check for pairs
      ts_config = {
        lua = { "string" }, -- Don't add pairs in lua string treesitter nodes
        javascript = { "template_string" }, -- Don't add pairs in JS template strings
        java = false, -- Don't check treesitter on java
      },
      disable_filetype = { "TelescopePrompt" }, -- Don't enable in telescope
      fast_wrap = {
        map = "<M-e>", -- Fast wrap with Alt+e
        chars = { "{", "[", "(", '"', "'" },
        pattern = [=[[%'%"%)%>%]%)%}%,]]=],
        end_key = "$",
        keys = "qwertyuiopzxcvbnmasdfghjkl",
        check_comma = true,
        highlight = "Search",
        highlight_grey = "Comment",
      },
    })

    -- Integrate with nvim-cmp (auto-insert closing pair on completion)
    cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
  end,
}