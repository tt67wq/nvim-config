return {
  -- use `mix format` for Elixir/HEEx
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        elixir = { "mix" },
        heex = { "mix" },
      },
    },
  },
}
