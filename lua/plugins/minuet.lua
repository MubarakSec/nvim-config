-- Strictly opt-in: set MINUET_ENABLE=1 to load local Ollama completions.
if vim.env.MINUET_ENABLE ~= "1" then
  return {}
end

return {
  {
    "milanglacier/minuet-ai.nvim",
    version = "6.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
      "saghen/blink.cmp",
      "nvim-lua/plenary.nvim",
    },
    opts = {
      provider = "openai_compatible",
      n_completions = 1,
      context_window = 4096,
      request_timeout = 10,
      throttle = 1500,
      debounce = 600,
      provider_options = {
        openai_compatible = {
          api_key = "ollama",
          end_point = "http://localhost:11434/v1/chat/completions",
          model = "qwen2.5-coder",
          name = "Ollama (local)",
          optional = {
            max_tokens = 56,
            top_p = 0.9,
            temperature = 0.2,
          },
        },
      },
      blink = {
        enable = true,
        providers = {
          name = "Minuet",
          opts = {
            transform = function(items)
              return items
            end,
          },
        },
      },
    },
    keys = {
      { "<leader>am", "<cmd>Minuet blink toggle<cr>", desc = "Toggle Minuet AI completion" },
    },
  },
}