local bg = "#181616"
local line = "#393836"

return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        separator_style = { "│", "│" },
        indicator = { style = "none" },
      },
      highlights = function(defaults)
        local hl = {}
        for name in pairs(defaults.highlights) do
          if name:find("separator") then
            hl[name] = { fg = line, bg = bg }
          elseif name:find("indicator") then
            hl[name] = { fg = bg, bg = bg }
          else
            hl[name] = { bg = bg }
          end
        end
        return hl
      end,
    },
  },
}
