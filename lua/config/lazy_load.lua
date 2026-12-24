local M = {}

local specs = {
  ["config.tutor"] = {
    commands = {
      "Tutor1", "Tutor1Reset", "TutorMap", "TutorStats", "TutorDaily",
      "TutorCheck", "TutorRetry", "TutorArena", "TutorArenaReset",
      "TutorTerminal", "Tutor2", "Tutor2Map", "Tutor2Stats",
      "Tutor2Daily", "Tutor2Check", "Tutor2Reset",
    },
    keys = {
      { "<leader>t", "Tutor1", "Resume Rival Academy" },
      { "<leader>tm", "TutorMap", "Academy campaign map" },
      { "<leader>tp", "TutorStats", "Academy progress" },
      { "<leader>td", "TutorDaily", "Academy daily circuit" },
      { "<leader>tc", "TutorCheck", "Clear Academy checkpoint" },
      { "<leader>tr", "TutorRetry", "Retry current arena" },
      { "<leader>ta", "TutorArena", "Open code arena" },
      { "<leader>T", "Tutor2", "Resume Rival Mastery" },
      { "<leader>t1", "Tutor1", "Resume Rival Academy" },
      { "<leader>t2", "Tutor2", "Resume Rival Mastery" },
      { "<leader>tM", "Tutor2Map", "Mastery section map" },
      { "<leader>tP", "Tutor2Stats", "Mastery Wing progress" },
      { "<leader>tD", "Tutor2Daily", "Mastery daily circuit" },
      { "<leader>tC", "Tutor2Check", "Clear Mastery checkpoint" },
      { "<leader>tw", "TutorTerminal", "Terminal workflow guide" },
    },
  },
  ["config.runner"] = {
    commands = { "RunCurrent", "RunLast", "RunStop" },
    keys = {
      { "<leader>r", "RunCurrent", "Run current file or project" },
      { "<leader>R", "RunLast", "Run previous command" },
      { "<leader>rs", "RunStop", "Stop running program" },
    },
  },
  ["config.teaching"] = {
    commands = { "TeachingMode" },
    keys = {
      { "<leader>uT", "TeachingMode", "Toggle teaching mode" },
    },
  },
}

local loaded = {}

function M.load(mod)
  if loaded[mod] then return end
  loaded[mod] = true
  local spec = specs[mod]
  if spec then
    for _, name in ipairs(spec.commands) do
      pcall(vim.api.nvim_del_user_command, name)
    end
  end
  require(mod)
end

function M.setup()
  for mod, spec in pairs(specs) do
    for _, name in ipairs(spec.commands) do
      vim.api.nvim_create_user_command(name, function(args)
        M.load(mod)
        local bang = args.bang and "!" or ""
        vim.cmd(("%s%s %s"):format(name, bang, args.args))
      end, { nargs = "*", bang = true, desc = "Load " .. mod })
    end
    for _, key in ipairs(spec.keys) do
      local lhs, cmd, desc = key[1], key[2], key[3]
      vim.keymap.set("n", lhs, function()
        M.load(mod)
        vim.cmd(cmd)
      end, { desc = desc })
    end
  end
end

return M
