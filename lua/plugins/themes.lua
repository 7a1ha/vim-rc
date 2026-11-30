return {
  {
    "rebelot/kanagawa.nvim",
    opts = {
      transparent = true,
      colors = {
        theme = {
          dragon = { ui = { bg_gutter = "#181616", float = { bg = "#181616", bg_border = "#181616" } } },
        },
      },
      overrides = function(c)
        return {
          StatusLine = { bg = "NONE" },
          StatusLineNC = { bg = "NONE" },
        }
      end,
    },
  },
    {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local theme = require("lualine.themes.kanagawa")
      for _, mode in pairs(theme) do
        if mode.b then
          mode.b.bg = "NONE"
        end
        if mode.c then
          mode.c.bg = "NONE"
        end
      end
      opts.options.theme = theme
    end,
  },
  { "rose-pine/neovim", name = "rose-pine" },
  { "ellisonleao/gruvbox.nvim" },
  { "catppuccin/nvim", name = "catppuccin" },
  { "LazyVim/LazyVim", opts = { colorscheme = "kanagawa-dragon" } },
}
