local opt = vim.opt

opt.encoding = "utf-8"
opt.fileencodings = { "ucs-bom", "utf-8", "cp1256", "latin1" }
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.cursorlineopt = "number,line"
opt.signcolumn = "yes"
opt.foldcolumn = "1"
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.breakindent = true

opt.wrap = false
opt.linebreak = true
opt.showbreak = "↳  "
opt.list = true
opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
  extends = "›",
  precedes = "‹",
}

opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.grepprg = "rg --vimgrep --smart-case --hidden --glob=!.git --glob=!node_modules"
opt.grepformat = "%f:%l:%c:%m"

opt.mouse = "a"
-- Only attach the system clipboard when a provider is available locally.
local has_clipboard = vim.fn.executable("wl-copy") == 1
  or vim.fn.executable("xclip") == 1
  or vim.fn.executable("xsel") == 1
if has_clipboard and vim.env.SSH_TTY == nil then
  opt.clipboard = "unnamedplus"
else
  opt.clipboard = ""
end
opt.completeopt = { "menu", "menuone", "noselect" }
opt.pumheight = 12
opt.confirm = true
opt.hidden = true

opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"
opt.laststatus = 3
opt.showmode = false
opt.cmdheight = 1
opt.winborder = "rounded"

opt.undofile = true
local state_dir = vim.fn.stdpath("state")
local swap_dir = state_dir .. "/swap"
local undo_dir = state_dir .. "/undo"
vim.fn.mkdir(swap_dir, "p")
vim.fn.mkdir(undo_dir, "p")
opt.directory = { swap_dir .. "//" }
opt.undodir = { undo_dir .. "//" }
opt.swapfile = true
opt.backup = false
opt.writebackup = true

opt.updatetime = 200
opt.timeoutlen = 300
opt.ttimeoutlen = 25
opt.autoread = true

opt.termguicolors = true
-- VTE terminals (Ptyxis, GNOME Terminal) do Arabic BiDi and shaping
-- themselves. Letting nvim pre-shape (arabicshape) conflicts with the
-- terminal and disconnects the letters, so hand both jobs to the terminal.
opt.termbidi = true
opt.arabicshape = false
opt.virtualedit = "block"
opt.sessionoptions = {
  "buffers",
  "curdir",
  "folds",
  "help",
  "tabpages",
  "winsize",
  "winpos",
  "terminal",
  "localoptions",
}

opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.foldmethod = "indent"
opt.fillchars = {
  eob = " ",
  fold = " ",
  foldopen = "",
  foldclose = "",
  foldsep = " ",
  diff = "╱",
}

opt.wildoptions:remove("pum")
opt.shortmess:append("WIcC")
