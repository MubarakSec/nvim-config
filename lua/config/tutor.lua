local function make_tutor_cmds(name, file)
  local path = vim.fn.stdpath("config") .. "/" .. file
  local bak = path .. ".bak"

  vim.api.nvim_create_user_command(name, function()
    vim.cmd("e " .. path)
  end, {})

  local reset_name = name .. "Reset"
  vim.api.nvim_create_user_command(reset_name, function()
    local f = io.open(bak, "r")
    if not f then
      vim.notify("Backup not found: " .. bak, vim.log.levels.ERROR)
      return
    end
    local content = f:read("*a")
    f:close()
    local out = io.open(path, "w")
    if out then
      out:write(content)
      out:close()
      vim.notify(name .. " reset. Reopen with :" .. name, vim.log.levels.INFO)
    end
  end, {})
end

make_tutor_cmds("Tutor1", "TUTOR.md")
make_tutor_cmds("Tutor2", "TUTOR2.md")

vim.keymap.set("n", "<leader>t", "<cmd>Tutor1<CR>", { desc = "Open Tutor1 (basics)" })
vim.keymap.set("n", "<leader>T", "<cmd>Tutor2<CR>", { desc = "Open Tutor2 (advanced)" })
vim.keymap.set("n", "<leader>t1", "<cmd>Tutor1<CR>", { desc = "Open Tutor1 (basics)" })
vim.keymap.set("n", "<leader>t2", "<cmd>Tutor2<CR>", { desc = "Open Tutor2 (advanced)" })
