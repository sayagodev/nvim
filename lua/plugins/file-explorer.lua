return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = function(_, opts)
      opts.filesystem = opts.filesystem or {}
      opts.filesystem.filtered_items = vim.tbl_deep_extend("force", opts.filesystem.filtered_items or {}, {
        hide_dotfiles = false,
        hide_gitignored = false,
        hide_hidden = false,
        hide_ignored = false,
        always_show = {
          ".gitignore",
          ".env",
          "docs",
        },
      })
      return opts
    end,
  },
}
