-- Minuet is strictly opt-in via MINUET_ENABLE=1 (see minuet.lua).
local minuet_enabled = vim.env.MINUET_ENABLE == "1"

local sources_default = { "lazydev", "lsp", "path", "snippets", "buffer" }
local providers = {
  lazydev = {
    name = "LazyDev",
    module = "lazydev.integrations.blink",
    score_offset = 100,
  },
}
if minuet_enabled then
  sources_default[#sources_default + 1] = "minuet"
  providers.minuet = {
    name = "Minuet",
    module = "minuet.blink",
    score_offset = -10,
  }
end

return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "none",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-y>"] = { "accept", "fallback" },
        ["<C-e>"] = { "hide", "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        accept = { auto_brackets = { enabled = false } },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 250,
          window = { border = "rounded" },
        },
        ghost_text = { enabled = false },
        menu = {
          border = "rounded",
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
          },
        },
      },
      sources = {
        default = sources_default,
        providers = providers,
      },
      snippets = { preset = "default" },
      signature = {
        enabled = true,
        window = { border = "rounded" },
      },
      cmdline = {
        keymap = { preset = "cmdline" },
        completion = { menu = { auto_show = false } },
      },
      fuzzy = { implementation = "lua" },
    },
    opts_extend = { "sources.default" },
  },

  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        { path = "nvim-dap-ui", words = { "dapui" } },
      },
    },
  },
}
