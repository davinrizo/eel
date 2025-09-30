-- lua/plugins/performance-dashboard.lua - Performance Metrics Dashboard
-- Story 3.3: Build Performance Dashboard

return {
  dir = vim.fn.stdpath("config") .. "/lua/utils", -- Not a real plugin, just using our utils
  name = "performance-dashboard",
  keys = {
    {
      "<leader>pd",
      function()
        require("utils.performance").show_dashboard()
      end,
      desc = "Performance dashboard",
    },
    {
      "<leader>pp",
      function()
        require("utils.performance").show_plugin_times()
      end,
      desc = "Plugin load times",
    },
  },
}