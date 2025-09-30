-- lua/utils/performance.lua - Performance Profiling Utilities
-- Story 1.3: Implement Startup Time Profiling Display

local M = {}

-- Timer storage
M.timers = {}

--- Start a named timer
--- @param name string Timer name
function M.start_timer(name)
  M.timers[name] = vim.loop.hrtime()
end

--- Stop a timer and return elapsed time in milliseconds
--- @param name string Timer name
--- @return number elapsed Elapsed time in ms
function M.stop_timer(name)
  if not M.timers[name] then
    return 0
  end

  local elapsed = (vim.loop.hrtime() - M.timers[name]) / 1e6 -- Convert ns to ms
  M.timers[name] = nil
  return elapsed
end

--- Display startup time as notification
function M.display_startup_time()
  local elapsed = M.stop_timer("startup")

  -- Determine notification level based on performance target
  local level = vim.log.levels.INFO
  if elapsed > 150 then
    level = vim.log.levels.WARN -- Yellow warning if > 150ms
  elseif elapsed > 200 then
    level = vim.log.levels.ERROR -- Red if > 200ms (LazyVim territory)
  end

  -- Display notification
  vim.notify(string.format("⚡ Loaded in %.0fms", elapsed), level, {
    title = "Neovim Startup",
    timeout = 2000, -- Auto-dismiss after 2 seconds
  })

  -- Log to history
  M.log_startup(elapsed)
end

--- Log startup time to history file
--- @param elapsed number Startup time in milliseconds
function M.log_startup(elapsed)
  local log_file = vim.fn.stdpath("data") .. "/startup_times.log"
  local timestamp = os.date("%Y-%m-%d %H:%M:%S")
  local line = string.format("%s,%.2f\n", timestamp, elapsed)

  -- Append to log file
  local file = io.open(log_file, "a")
  if file then
    file:write(line)
    file:close()
  end
end

--- Get memory usage in MB
--- @return number memory Memory usage in MB
function M.get_memory_usage()
  local mem_kb = vim.fn.system("ps -o rss= -p " .. vim.fn.getpid())
  return tonumber(mem_kb) / 1024 -- Convert KB to MB
end

--- Get plugin load times from lazy.nvim
--- @return table plugin_times Table of plugin names and load times
function M.get_plugin_times()
  local ok, lazy = pcall(require, "lazy")
  if not ok then
    return {}
  end

  local plugins = lazy.plugins()
  local times = {}

  for _, plugin in ipairs(plugins) do
    if plugin._ and plugin._.loaded then
      local load_time = plugin._.loaded.time or 0
      table.insert(times, {
        name = plugin.name,
        time = load_time,
      })
    end
  end

  -- Sort by time (descending)
  table.sort(times, function(a, b)
    return a.time > b.time
  end)

  return times
end

--- Read startup time history
--- @param limit number Maximum number of entries to return
--- @return table history Array of {timestamp, time} entries
function M.get_startup_history(limit)
  limit = limit or 10
  local log_file = vim.fn.stdpath("data") .. "/startup_times.log"
  local history = {}

  local file = io.open(log_file, "r")
  if not file then
    return history
  end

  for line in file:lines() do
    local timestamp, time = line:match("([^,]+),([%d.]+)")
    if timestamp and time then
      table.insert(history, {
        timestamp = timestamp,
        time = tonumber(time),
      })
    end
  end
  file:close()

  -- Get last N entries
  local start = math.max(1, #history - limit + 1)
  local result = {}
  for i = start, #history do
    table.insert(result, history[i])
  end

  return result
end

--- Show performance dashboard
function M.show_dashboard()
  local memory = M.get_memory_usage()
  local history = M.get_startup_history(5)
  local plugin_times = M.get_plugin_times()

  -- Create buffer
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
  vim.api.nvim_buf_set_option(buf, "filetype", "performance")

  -- Build content
  local lines = {
    "╭──────────────────────────────────────────────────────────╮",
    "│          ⚡ Fishy Performance Dashboard ⚡              │",
    "╰──────────────────────────────────────────────────────────╯",
    "",
    "📊 Current Session",
    "─────────────────────────────────────────────────────────────",
    string.format("  Memory Usage: %.2f MB", memory),
    string.format("  Active Buffers: %d", #vim.api.nvim_list_bufs()),
    string.format("  LSP Clients: %d", #vim.lsp.get_active_clients()),
    "",
    "⏱️  Recent Startup Times (last 5)",
    "─────────────────────────────────────────────────────────────",
  }

  if #history > 0 then
    for _, entry in ipairs(history) do
      table.insert(lines, string.format("  %s: %.0fms", entry.timestamp, entry.time))
    end

    -- Calculate average
    local total = 0
    for _, entry in ipairs(history) do
      total = total + entry.time
    end
    local avg = total / #history
    table.insert(lines, "")
    table.insert(lines, string.format("  Average: %.0fms", avg))
  else
    table.insert(lines, "  No history available")
  end

  table.insert(lines, "")
  table.insert(lines, "🔌 Top 10 Slowest Plugins")
  table.insert(lines, "─────────────────────────────────────────────────────────────")

  if #plugin_times > 0 then
    for i = 1, math.min(10, #plugin_times) do
      local plugin = plugin_times[i]
      table.insert(lines, string.format("  %2d. %-40s %.2fms", i, plugin.name, plugin.time))
    end
  else
    table.insert(lines, "  No plugin timing data available")
  end

  table.insert(lines, "")
  table.insert(lines, "Press 'q' or <Esc> to close")

  -- Set buffer lines
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.api.nvim_buf_set_option(buf, "modifiable", false)

  -- Calculate window size
  local width = 70
  local height = #lines + 2
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  -- Open floating window
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  -- Set keymaps to close
  local opts = { noremap = true, silent = true }
  vim.api.nvim_buf_set_keymap(buf, "n", "q", ":close<CR>", opts)
  vim.api.nvim_buf_set_keymap(buf, "n", "<Esc>", ":close<CR>", opts)
end

--- Show plugin load times in telescope picker
function M.show_plugin_times()
  local plugin_times = M.get_plugin_times()

  if #plugin_times == 0 then
    vim.notify("No plugin timing data available", vim.log.levels.WARN)
    return
  end

  -- Create buffer
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
  vim.api.nvim_buf_set_option(buf, "filetype", "performance")

  local lines = {
    "Plugin Load Times",
    "─────────────────────────────────────────────────────────────",
    "",
  }

  for i, plugin in ipairs(plugin_times) do
    table.insert(lines, string.format("%3d. %-40s %.2fms", i, plugin.name, plugin.time))
  end

  table.insert(lines, "")
  table.insert(lines, "Press 'q' or <Esc> to close")

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.api.nvim_buf_set_option(buf, "modifiable", false)

  local width = 70
  local height = math.min(#lines + 2, math.floor(vim.o.lines * 0.8))
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  local opts = { noremap = true, silent = true }
  vim.api.nvim_buf_set_keymap(buf, "n", "q", ":close<CR>", opts)
  vim.api.nvim_buf_set_keymap(buf, "n", "<Esc>", ":close<CR>", opts)
end

return M