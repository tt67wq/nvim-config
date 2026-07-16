return {
  -- pyright with venv auto-detection
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              pythonPath = function()
                local venv = os.getenv("VIRTUAL_ENV")
                if venv then
                  return vim.fn.expand(venv .. "/bin/python")
                end
                return vim.fn.exepath("python3") or vim.fn.exepath("python")
              end,
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
              },
            },
          },
        },
      },
    },
  },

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

  -- use mini.starter instead of alpha
  { import = "lazyvim.plugins.extras.ui.mini-starter" },

  -- add jsonls and schemastore
  { import = "lazyvim.plugins.extras.lang.json" },

  -- typescript extra
  { import = "lazyvim.plugins.extras.lang.typescript" },

  -- go extra (gopls, dap-go, golangci-lint, conform, neotest)
  { import = "lazyvim.plugins.extras.lang.go" },

  -- zig extra (zls, treesitter, neotest)
  { import = "lazyvim.plugins.extras.lang.zig" },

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
