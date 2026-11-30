-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd({ "BufNewFile", "BufReadPost" }, {
  pattern = "*.c",
  callback = function()
    -- only fill files that are empty
    if vim.api.nvim_buf_line_count(0) > 1 or vim.fn.getline(1) ~= "" then
      return
    end

    vim.api.nvim_buf_set_lines(0, 0, -1, false, {
      "#include <stdio.h>",
      "",
      "int main(void)",
      "{",
      '  printf("");',
      "  return 0;",
      "}",
    })

    -- put the cursor between the quotes
    vim.api.nvim_win_set_cursor(0, { 5, 10 })
  end,
})
-- blank line under the tab bar, only while it's showing
vim.api.nvim_create_autocmd({ "BufAdd", "BufDelete", "BufEnter", "TabEnter", "TabClosed" }, {
  callback = function()
    vim.defer_fn(function()
      local visible = vim.o.showtabline == 2 or (vim.o.showtabline == 1 and vim.fn.tabpagenr("$") > 1)
      local wanted = visible and " " or ""
      if vim.go.winbar ~= wanted then
        vim.go.winbar = wanted
      end
    end, 50)
  end,
})
