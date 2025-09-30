-- lua/plugins/surround.lua - Surround Text Objects
-- Story 2.7: Implement Auto-Pairs and Quality-of-Life Features

return {
  "kylechui/nvim-surround",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-surround").setup({
      -- Default keymaps:
      -- ys{motion}{char} - Add surrounding in normal mode
      -- ds{char} - Delete surrounding
      -- cs{target}{replacement} - Change surrounding
      -- S{char} - Add surrounding in visual mode
      keymaps = {
        insert = "<C-g>s",
        insert_line = "<C-g>S",
        normal = "ys",
        normal_cur = "yss",
        normal_line = "yS",
        normal_cur_line = "ySS",
        visual = "S",
        visual_line = "gS",
        delete = "ds",
        change = "cs",
      },
    })
  end,
}