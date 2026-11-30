return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers.clangd.cmd = {
        "clangd",
        "--background-index",
        "--header-insertion=never",
        "--completion-style=bundled",
        "--function-arg-placeholders=false",
        "--query-driver=C:/msys64/ucrt64/bin/*.exe",
      }
    end,
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = { ghost_text = { enabled = false } },
      keymap = { preset = "super-tab" },
      sources = {
        per_filetype = { c = { "lsp", "path" } },
        providers = {
          lsp = {
            transform_items = function(_, items)
              if vim.bo.filetype ~= "c" then
                return items
              end
              local snippet = require("blink.cmp.types").CompletionItemKind.Snippet
              return vim.tbl_filter(function(item)
                return item.kind ~= snippet
              end, items)
            end,
          },
        },
      },
    },
  },
}
