return {
  -- LSP para HTML, CSS, Emmet, Bash
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {},
        cssls = {},
        emmet_ls = {},
        bashls = {},
      },
    },
  },

  -- Treesitter parsers para todos los lenguajes
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "astro",
        "php",
        "bash",
        "json",
        "json5",
        "toml",
        "yaml",
        "markdown",
        "markdown_inline",
      })
    end,
  },

  -- Herramientas Mason (formatters, linters)
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "prettier",
        "phpcs",
        "php-cs-fixer",
        "shellcheck",
        "shfmt",
        "stylua",
      })
    end,
  },
}
