local M = {}
local state = { active = false, saved = {}, stopped_clients = {} }
local ns = vim.api.nvim_create_namespace("teaching_blocks")

--- Last command display (bottom cmd line) --------------------------------
local cmd_buf = {}
local cmd_timer = vim.uv.new_timer()
local cmd_ns = vim.api.nvim_create_namespace("teaching_cmd")

local function echo_cmd(text)
  vim.api.nvim_echo({{ "  " .. text, "Comment" }}, false, {})
end

local function clear_cmd()
  cmd_buf = {}
  vim.api.nvim_echo({{ "", "None" }}, false, {})
end

local function finalize_cmd()
  if #cmd_buf == 0 then return end
  local text = table.concat(cmd_buf, "")
  cmd_buf = {}
  echo_cmd(text)
  cmd_timer:start(1500, 0, vim.schedule_wrap(clear_cmd))
end

local function on_key(raw)
  if raw:byte(1) == 128 then return end

  local mode = vim.api.nvim_get_mode().mode
  if mode == "n" or mode == "no" or mode == "v" or mode == "V" or mode == "c" or mode == "s" then
    if raw == "<CR>" or raw == "<Esc>" then
      if #cmd_buf > 0 then finalize_cmd() end
    else
      cmd_buf[#cmd_buf + 1] = raw
      cmd_timer:stop()
      cmd_timer:start(350, 0, vim.schedule_wrap(finalize_cmd))
    end
  elseif #cmd_buf > 0 then
    finalize_cmd()
  end
end

local function start_cmdwatch()
  vim.on_key(on_key, cmd_ns)
end

local function stop_cmdwatch()
  pcall(vim.on_key, nil, cmd_ns)
  cmd_timer:stop()
  clear_cmd()
end

--- Block separators ------------------------------------------------------
local function clear_marks()
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    pcall(vim.api.nvim_buf_clear_namespace, b, ns, 0, -1)
  end
end

local function add_block_hints(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
  if not ok then return end
  local root = parser:parse()[1]:root()
  local ok2, query = pcall(vim.treesitter.query.parse, "python", [[
    (function_definition) @def
    (class_definition) @class
  ]])
  if not ok2 then return end
  local seen = {}
  for _, node, _ in query:iter_captures(root, bufnr, 0, -1) do
    local row = node:start()
    if not seen[row] then
      seen[row] = true
      vim.api.nvim_buf_set_extmark(bufnr, ns, row, 0, {
        sign_text = "╎",
        sign_hl_group = "Comment",
        priority = 200,
      })
    end
  end
end

--- Save / restore helpers -----------------------------------------------
local function save_hl(name)
  state.saved[name] = vim.api.nvim_get_hl(0, { name = name })
end

local function restore_hl(name)
  local hl = state.saved[name]
  if hl then pcall(vim.api.nvim_set_hl, 0, name, hl) end
end

local function save_opt(name)
  state.saved[name] = vim.o[name]
end

local function restore_opt(name)
  local v = state.saved[name]
  if v ~= nil then pcall(function() vim.o[name] = v end) end
end

--- Teaching mode ---------------------------------------------------------
function M.enable()
  if state.active then return end
  state.saved = {}

  save_hl("SnacksIndent")
  save_hl("CursorLine")
  save_hl("CursorLineNr")
  save_hl("LineNr")
  save_hl("Cursor")

  save_opt("shiftwidth")
  save_opt("signcolumn")
  save_opt("foldcolumn")
  save_opt("showtabline")
  save_opt("laststatus")
  save_opt("cmdheight")
  save_opt("showmode")
  save_opt("showcmd")
  save_opt("wrap")
  save_opt("scrolloff")
  save_opt("sidescrolloff")
  save_opt("guicursor")
  save_opt("pumblend")
  save_opt("winblend")
  save_opt("list")
  save_opt("listchars")
  save_opt("relativenumber")
  save_opt("number")

  vim.cmd("set signcolumn=yes foldcolumn=0 showtabline=0 laststatus=0 cmdheight=2 showmode showcmd")
  vim.cmd("set wrap scrolloff=16 sidescrolloff=16")
  vim.cmd("set guicursor=a:block-Cursor")
  vim.cmd("set pumblend=10 winblend=10")
  vim.cmd("set norelativenumber number")

  state.saved.diag_config = vim.diagnostic.config()
  vim.diagnostic.config({ virtual_text = false, signs = false, underline = false, update_in_insert = false })

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if client.name == "ruff" then
      vim.lsp.stop_client(client.id, true)
      state.stopped_clients[#state.stopped_clients + 1] = client.id
    end
  end

  vim.bo.shiftwidth = 4
  pcall(require("snacks").indent.enable)

  vim.cmd("highlight SnacksIndent guifg=#45475a guibg=NONE")
  vim.cmd("highlight CursorLine guibg=#585b70")
  vim.cmd("highlight LineNr guifg=#a6adc8 gui=bold")

  for _, win in ipairs(vim.api.nvim_list_wins()) do
    vim.wo[win].conceallevel = 0
    vim.wo[win].spell = false
  end

  clear_marks()
  add_block_hints()
  start_cmdwatch()

  vim.cmd("redraw!")
  state.active = true
  vim.notify("Teaching mode ON")
end

function M.disable()
  if not state.active then return end

  stop_cmdwatch()

  restore_hl("SnacksIndent")
  restore_hl("CursorLine")
  restore_hl("CursorLineNr")
  restore_hl("LineNr")
  restore_hl("Cursor")

  restore_opt("shiftwidth")
  restore_opt("signcolumn")
  restore_opt("foldcolumn")
  restore_opt("showtabline")
  restore_opt("laststatus")
  restore_opt("cmdheight")
  restore_opt("showmode")
  restore_opt("showcmd")
  restore_opt("wrap")
  restore_opt("scrolloff")
  restore_opt("sidescrolloff")
  restore_opt("guicursor")
  restore_opt("pumblend")
  restore_opt("winblend")
  restore_opt("list")
  restore_opt("listchars")
  restore_opt("relativenumber")
  restore_opt("number")

  if state.saved.diag_config then
    pcall(vim.diagnostic.config, state.saved.diag_config)
  end

  -- Restart any LSP clients that were stopped for teaching mode
  if #state.stopped_clients > 0 then
    pcall(vim.cmd, "LspRestart")
  end
  state.stopped_clients = {}

  clear_marks()
  vim.cmd("redraw!")
  pcall(vim.cmd, "edit")

  state.saved = {}
  state.stopped_clients = {}
  state.active = false
  vim.notify("Teaching mode OFF")
end

function M.toggle()
  if state.active then M.disable() else M.enable() end
end

vim.api.nvim_create_user_command("TeachingMode", function(args)
  if args.bang then M.disable() elseif state.active then M.disable() else M.enable() end
end, { bang = true, desc = "Toggle teaching mode" })

vim.keymap.set("n", "<leader>uT", M.toggle, { desc = "Toggle teaching mode" })

return M
