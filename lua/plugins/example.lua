return {
  -- ruff formatter for Python, auto-format on save
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft["python"] = { "ruff_format" }
      opts.default_format_opts = opts.default_format_opts or {}
      opts.default_format_opts.timeout_ms = 500
    end,
  },

  -- add more treesitter parsers
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "tsx",
        "typescript",
        "vim",
        "yaml",
      },
    },
  },

  -- ensure mason installs tools (including ruff)
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "ruff",
        "stylua",
        "shellcheck",
        "shfmt",
        "flake8",
        "elixir-ls",
      })
    end,
  },
}
