return {
  {
    "nvimtools/none-ls.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "mason-org/mason.nvim",
    },
    config = function()
      local null_ls = require("null-ls")

      null_ls.setup({
        debounce = 250,
        sources = {
          null_ls.builtins.formatting.stylua,
          null_ls.builtins.formatting.prettier.with({
            prefer_local = "node_modules/.bin",
          }),
          null_ls.builtins.formatting.isort.with({
            prefer_local = ".venv/bin",
          }),
          null_ls.builtins.formatting.black.with({
            prefer_local = ".venv/bin",
          }),
          null_ls.builtins.formatting.shfmt,
          null_ls.builtins.diagnostics.markdownlint_cli2,
          null_ls.builtins.diagnostics.shellcheck,
        },
      })

      require("config.format").setup()
    end,
    keys = {
      {
        "<leader>cf",
        function()
          require("config.format").format({ force = true, notify = true })
        end,
        desc = "Format buffer",
      },
      {
        "<leader>uf",
        function()
          require("config.format").toggle()
        end,
        desc = "Toggle autoformat",
      },
      {
        "<leader>uF",
        function()
          require("config.format").toggle(vim.api.nvim_get_current_buf())
        end,
        desc = "Toggle buffer autoformat",
      },
    },
  },
}
