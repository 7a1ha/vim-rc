local file = vim.fn.stdpath("config") .. "/header.txt"
local art = vim.fn.filereadable(file) == 1 and vim.fn.readfile(file) or {}

-- trim trailing whitespace and drop the common left indent so the block's
-- visible bounds are the real bounds of the art
local indent = math.huge
for i, l in ipairs(art) do
  l = l:gsub("%s+$", "")
  art[i] = l
  if l ~= "" then
    indent = math.min(indent, #l:match("^%s*"))
  end
end
if indent == math.huge then
  indent = 0
end

local art_width = 0
for i, l in ipairs(art) do
  art[i] = l:sub(indent + 1)
  art_width = math.max(art_width, vim.fn.strdisplaywidth(art[i]))
end

-- pad every line to the same width so the block centers as one unit
for i, l in ipairs(art) do
  art[i] = l .. string.rep(" ", art_width - vim.fn.strdisplaywidth(l))
end

-- dashboard must be at least as wide as the art and the menu box (53),
-- and share the art's parity so integer centering has no 1-cell offset
local width = math.max(60, art_width)
if (width - art_width) % 2 == 1 then
  width = width + 1
end

local function line(s, pad)
  return { text = { { s, hl = "SnacksDashboardDesc" } }, align = "center", padding = pad }
end
local function row(a, b)
  return line((" %-25s│ %-24s "):format("  " .. a, b))
end
local function edge(l, m, r)
  return l .. string.rep("─", 25) .. m .. string.rep("─", 25) .. r
end

local sections = {
  { section = "header", padding = 1 },
  line("hello again.", 1),
  line(edge("┌", "┬", "┐")),
  row("[f] find files", "[r] recent files"),
  row("[g] find text", "[c] config"),
  row("[s] restore session", "[n] new file"),
  row("[l] lazy", "[q] quit"),
  line(edge("└", "┴", "┘"), 1),
  function()
    local s = require("lazy.stats").stats()
    local v = vim.version()
    return line(
      ("%s  •  %d plugins  •  %.2fms  •  v%d.%d.%d"):format(
        os.date("%d-%m-%Y  %H:%M"),
        s.count,
        s.startuptime,
        v.major,
        v.minor,
        v.patch
      )
    )
  end,
}

local keys = {
  f = ":lua Snacks.dashboard.pick('files')",
  g = ":lua Snacks.dashboard.pick('live_grep')",
  s = ":lua require('persistence').load()",
  l = ":Lazy",
  r = ":lua Snacks.dashboard.pick('oldfiles')",
  c = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
  n = ":ene | startinsert",
  q = ":qa",
}
for key, action in pairs(keys) do
  table.insert(sections, { key = key, action = action, hidden = true })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.schedule(function()
      vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#a6a69c" })
      vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#8a8a83" })
    end)
  end,
})

return {
  {
    "folke/snacks.nvim",
    opts = { dashboard = { width = width, preset = { header = table.concat(art, "\n") }, sections = sections } },
  },
}
