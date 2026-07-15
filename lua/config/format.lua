local M = {}

vim.g.autoformat = true

local priorities = {
  ["null-ls"] = 100,
  ruff = 90,
  gopls = 80,
  rust_analyzer = 80,
  clangd = 80,
  dartls = 80,
  lua_ls = 70,
  ts_ls = 70,
  jsonls = 70,
  yamlls = 70,
  html = 70,
  cssls = 70,
}

local function enabled(bufnr)
  if vim.b[bufnr].autoformat ~= nil then
    return vim.b[bufnr].autoformat
  end
  return vim.g.autoformat ~= false
end

local function formatter_client(bufnr)
  local clients = vim.lsp.get_clients({
    bufnr = bufnr,
    method = "textDocument/formatting",
  })

  table.sort(clients, function(a, b)
    return (priorities[a.name] or 0) > (priorities[b.name] or 0)
  end)

  return clients[1]
end

function M.format(opts)
  opts = opts or {}
  local bufnr = opts.bufnr or vim.api.nvim_get_current_buf()

  if not opts.force and not enabled(bufnr) then
    return
  end

  local client = formatter_client(bufnr)
  if not client then
    if opts.notify then
      vim.notify("No formatter is available for this buffer", vim.log.levels.WARN, { title = "Format" })
    end
    return
  end

  vim.lsp.buf.format({
    bufnr = bufnr,
    async = opts.async == true,
    timeout_ms = opts.timeout_ms or 3000,
    filter = function(candidate)
      return candidate.id == client.id
    end,
  })
end

function M.toggle(bufnr)
  if bufnr then
    local value = not enabled(bufnr)
    vim.b[bufnr].autoformat = value
    vim.notify("Format on save " .. (value and "enabled" or "disabled") .. " for this buffer")
    return
  end

  vim.g.autoformat = not vim.g.autoformat
  vim.notify("Format on save " .. (vim.g.autoformat and "enabled" or "disabled") .. " globally")
end

function M.info()
  local bufnr = vim.api.nvim_get_current_buf()
  local client = formatter_client(bufnr)
  local scope = vim.b[bufnr].autoformat == nil and "global" or "buffer"
  local state = enabled(bufnr) and "enabled" or "disabled"
  local name = client and client.name or "none"
  vim.notify(("Format on save: %s (%s)\nFormatter: %s"):format(state, scope, name), nil, { title = "Format" })
end

function M.setup()
  vim.api.nvim_create_user_command("Format", function()
    M.format({ force = true, notify = true })
  end, { desc = "Format the current buffer" })

  vim.api.nvim_create_user_command("FormatInfo", M.info, { desc = "Show formatter status" })
  vim.api.nvim_create_user_command("FormatToggle", function(args)
    M.toggle(args.bang and vim.api.nvim_get_current_buf() or nil)
  end, { bang = true, desc = "Toggle format on save (! for buffer)" })

  vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("rival_format_on_save", { clear = true }),
    callback = function(event)
      M.format({ bufnr = event.buf })
    end,
  })
end

return M
