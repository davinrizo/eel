-- lua/plugins/lualine.lua - Status Line Configuration
-- Story 2.5: Configure Status Line with lualine

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons", -- Optional, for file icons
  },
  config = function()
    -- Custom component for LSP status
    local function lsp_status()
      local clients = vim.lsp.get_active_clients()
      if next(clients) == nil then
        return ""
      end

      local client_names = {}
      for _, client in pairs(clients) do
        table.insert(client_names, client.name)
      end

      return " " .. table.concat(client_names, ", ")
    end

    -- Custom component for file location (line:column)
    local function location()
      local line = vim.fn.line(".")
      local col = vim.fn.virtcol(".")
      return string.format("%d:%d", line, col)
    end

    -- Custom component for file progress (percentage through file)
    local function progress()
      local cur = vim.fn.line(".")
      local total = vim.fn.line("$")
      if cur == 1 then
        return "Top"
      elseif cur == total then
        return "Bot"
      else
        return string.format("%d%%%%", math.floor(cur / total * 100))
      end
    end

    require("lualine").setup({
      options = {
        theme = "tokyonight", -- Match colorscheme
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true, -- Single statusline for all windows
        refresh = {
          statusline = 1000, -- Refresh every 1 second (performance)
          tabline = 1000,
          winbar = 1000,
        },
      },
      sections = {
        -- Left side
        lualine_a = { "mode" },
        lualine_b = {
          {
            "branch",
            icon = "",
          },
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
          },
        },
        lualine_c = {
          {
            "filename",
            path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
            symbols = {
              modified = "[+]",
              readonly = "[-]",
              unnamed = "[No Name]",
            },
          },
        },

        -- Right side
        lualine_x = {
          {
            "diagnostics",
            sources = { "nvim_diagnostic" },
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
          },
          lsp_status,
          "encoding",
          {
            "fileformat",
            symbols = {
              unix = "LF",
              dos = "CRLF",
              mac = "CR",
            },
          },
          "filetype",
        },
        lualine_y = { location },
        lualine_z = { progress },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      extensions = {
        "lazy", -- Plugin manager integration
        "mason", -- LSP installer integration
      },
    })
  end,
}