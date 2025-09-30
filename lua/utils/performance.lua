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

return M