return {
  {
    "folke/tokyonight.nvim",
    opts = {
      on_highlights = function(hl)
        local sep = { fg = "#545c7e", bg = "#222436" }
        hl.BufferLineSeparator = sep
        hl.BufferLineSeparatorVisible = sep
        hl.BufferLineSeparatorSelected = sep
        hl.BufferLineIndicatorSelected = { bg = "#222436" }
        hl.TabLineFill = { bg = "#222436" }
        local bright = "#828bb8"
        hl.WinBar = { bg = "NONE" }
        hl.WinBarNC = { bg = "NONE" }
        hl.AbsLineNr = { fg = "#3b4261" } -- absolute: original dim color
        hl.AbsCursorLineNr = { fg = "#7a524c", bold = true }
        hl.LineNr = { fg = bright } -- relative: bright
        hl.LineNrAbove = { fg = bright }
        hl.LineNrBelow = { fg = bright }
        hl.CursorLineNr = { fg = "#ff966c", bold = true }
      end,
    },
  },
}
