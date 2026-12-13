-- Markdown rendering (WYSIWYG-style inline preview for markdown buffers)
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {},
  },
  -- Make sure the markdown treesitter parsers are available for highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
        "markdown",
        "markdown_inline",
      })
    end,
  },
}