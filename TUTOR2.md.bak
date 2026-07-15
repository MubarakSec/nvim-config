===============================================================================
=                       NVIM ADVANCED TUTOR (TUTOR2)                         =
=                                                                            =
=  OPEN:  :Tutor2          or  <leader>T                                    =
=  RESET: :Tutor2Reset                                                      =
=                                                                            =
=  This covers: registers, marks, folds, quickfix, buffers,                  =
=  :g command, capture groups, diff, terminal, and more advanced workflows.  =
===============================================================================










===============================================================================
= LESSON 1: REGISTERS (THE CLIPBOARD ON STEROIDS)                           =
===============================================================================

  Every time you delete or yank text, vim stores it in a "register".
  Registers are named slots. The default is the `"` (unnamed) register.

  CRITICAL REGISTERS:
    ""        unnamed register (last yank/delete)
    "0        last yank (yy, yw, etc.) — never overwritten by delete!
    "1 to "9  delete history (1=last delete, 9=oldest)
    "+        system clipboard (shared with other apps)
    "*        selection clipboard (middle-click on Linux)
    "a to "z  named registers (YOURS to use)

  Using a register:  `"x` before the command where x is the register.

  ---> EXERCISE: Yank a line, then paste from register 0.

  1. Move to the line below.
  2. Press  "ayy  (yank line into register 'a')
  3. Press  j  to move down
  4. Press  "ap   (paste from register 'a')

  This line gets yanked into register a.

  Now paste it here: (move cursor here first)

  ---> EXERCISE: Copy to system clipboard.

  1. Move to the line below.
  2. Press  "+yy  to yank into system clipboard.
  3. Open any other app and Ctrl+V to paste.

  This text is going to your system clipboard.

  ---> EXERCISE: See what's in your registers.

  :reg          show all registers
  :reg "a       show specific register

  Press  :reg  now and look at the output. Press q to close.

===============================================================================
= LESSON 2: MARKS (BOOKMARKS FOR YOUR CODE)                                 =
===============================================================================

  Marks let you bookmark positions in a file and jump back instantly.

    ma        set mark 'a' at cursor position
    `a        jump to mark 'a' (exact position)
    'a        jump to line of mark 'a' (first non-whitespace)
    `.        jump to last edited position
    `^        jump to last inserted position
    `"        jump to last file position (when you left the file)
    `[        jump to start of last change
    `]        jump to end of last change
    :marks    show all marks
    :delm a   delete mark 'a'

  Global marks (capital letters = file-specific, lowercase = file-local):
    mA        set mark 'A' — works across files!
    `A        jump to mark 'A' from ANY file

  ---> EXERCISE: Set marks and jump between them.

  1. Move to the line ★A below. Press  ma  (set mark 'a')
  2. Move to the line ★B below. Press  mb  (set mark 'b')
  3. Press  `a  to jump back to ★A
  4. Press  `b  to jump back to ★B

  ★A  This is where mark A is set. Come back here with `a.

  Some text in between.

  ★B  This is where mark B is set. Come back here with `b.

  Try  `.  to jump to your last edit (place cursor here and type something):

  (press i, type "hi", Esc, then press `. to come back)

===============================================================================
= LESSON 3: FOLDS (COLLAPSE CODE SECTIONS)                                  =
===============================================================================

  Folds let you collapse/hide sections of code.

    zc        close fold
    zo        open fold
    zR        open ALL folds
    zM        close ALL folds
    za        toggle fold
    zf        create fold (visual selection first)
    zd        delete fold

  Treesitter can auto-fold code. Try on the code below.

  ---> EXERCISE: Fold the function below.

  1. Move cursor inside the function body (any line between { and }).
  2. Press  zc  to close the fold.
  3. Press  zo  to open it back.
  4. Press  zM  to close all folds.
  5. Press  zR  to open all folds.

  function hello() {
    console.log("this is inside a function");
    console.log("it can be folded");
    console.log("try zc to collapse this");
    console.log("then zo to expand");
  }

  In real code, tree-sitter handles folding. Try it on any .lua or .py file.

===============================================================================
= LESSON 4: THE GLOBAL COMMAND (:g)                                         =
===============================================================================

  :g is one of vim's most powerful commands. It runs a command on every
  line matching a pattern.

    :g/pattern/command     run command on lines matching pattern
    :g!/pattern/command    run command on lines NOT matching pattern
    :v/pattern/command     same as :g! (v for "inverse")

  Combined with:
    d     delete line
    t$    copy line to end of file
    m$    move line to end of file
    s//   substitute on those lines
    norm  run normal mode commands

  ---> EXERCISE: Delete all lines containing "DELETE_ME".

  Press:  :g/DELETE_ME/d

  This line should stay.

  DELETE_ME this line will be deleted
  DELETE_ME this line will be deleted too

  This line should also stay.

  ---> EXERCISE: Copy all ERROR lines to end of file.

  Press:  :g/ERROR/t$

  [INFO]  System started
  [ERROR] Connection failed
  [INFO]  Processing data
  [ERROR] Timeout occurred

===============================================================================
= LESSON 5: BUFFERS (THE REAL TAB SYSTEM)                                   =
===============================================================================

  In nvim, "buffers" are open files. Windows are views into buffers.
  Tabs are collections of windows. Most people overuse tabs. Use buffers.

    :ls             list all buffers
    :b 3            open buffer number 3
    :bname<Tab>     tab-complete buffer name
    :bn             next buffer
    :bp             previous buffer
    :bd             close buffer (delete)
    :bw             wipe buffer (force remove)

  ---> EXERCISE: Practice buffer navigation.

  1. Press  :ls  to see all buffers. Note the numbers.
  2. Press  :b  followed by a buffer number, then Enter.
  3. Press  :bn  to go to next buffer.
  4. Press  :bp  to go to previous buffer.

  Our <leader>fb (Snacks buffers) is the easiest way.
  Press  <leader>fb  now and switch to another buffer.

===============================================================================
= LESSON 6: JUMP LIST & CHANGE LIST                                         =
===============================================================================

  Vim tracks everywhere you've been and everything you've changed.

    Ctrl+o        jump back in jump list
    Ctrl+i        jump forward in jump list
    :jumps        show jump list

    g;            jump to previous change position
    g,            jump to next change position
    :changes      show change list

  These let you teleport through your edit history.

  ---> EXERCISE: Walk through your movements.

  1. Press  Ctrl+o  repeatedly — you'll jump back to earlier positions.
  2. Press  Ctrl+i  to go forward again.
  3. Press  g;  to jump to your last edit spot.
  4. Press  g,  to go forward through changes.

  (This exercise works best after you've been editing for a while —
  come back to it after working on real code for 10 minutes)

===============================================================================
= LESSON 7: SUBSTITUTE WITH CAPTURE GROUPS                                  =
===============================================================================

  The substitute command can capture and rearrange text with \( \) and \1 \2.

    :s/\(pattern\)/replacement with \1/

  ---> EXERCISE: Swap first and last name.

  Move to each line and press:
    :s/\(.*\) \(.*\)/\2, \1/

  John Smith
  Jane Doe
  Alice Wonderland

  (press : then use ↑ to get the command back for each line,
  or use :%s/\(.*\) \(.*\)/\2, \1/g to do all at once)

  ---> EXERCISE: Convert snake_case to camelCase.

  Press:  :%s/_\(.\)/\U\1/g

  my_variable_name
  user_id
  total_count

  \U = uppercase, \L = lowercase, \u = next char upper, \l = next char lower
  \1, \2, \3 = capture groups

===============================================================================
= LESSON 8: DIFF MODE                                                        =
===============================================================================

  Compare two files side by side. Shows differences highlighted.

    nvim -d file1 file2          from terminal
    :diffthis                    in current window
    :diffoff                     turn off diff
    :diffupdate                  re-scan differences
    ]c                          next difference
    [c                          previous difference
    do                          diff obtain (pull from other side)
    dp                          diff put (push to other side)

  ---> EXERCISE: Create two buffers and diff them.

  1. :new       (create a new empty buffer)
  2. Type "hello world" then press Enter
  3. Type "goodbye world"
  4. Press  Ctrl+ww  to switch windows
  5. :diffthis
  6. Ctrl+ww to switch back
  7. :diffthis
  8. Press  ]c  and  [c  to move between diffs
  9. Press  do  to obtain a change from the other side

===============================================================================
= LESSON 9: NVIM TERMINAL                                                     =
===============================================================================

  Nvim has a built-in terminal. No need to alt-tab.

    :term             open terminal in split
    :term python3     open terminal running python
    :term node        open terminal running node

  Inside terminal:
    i               enter terminal mode (to type)
    Ctrl+\ Ctrl+n   leave terminal mode (back to normal)
    Esc             also leaves terminal mode

  You can navigate the terminal output with normal vim keys
  AFTER pressing Ctrl+\ Ctrl+n to leave terminal mode.
  Select text with v, yank with y.

  ---> EXERCISE: Run a command in terminal.

  1. :term ls -la
  2. Press  i  to interact with the terminal if needed
  3. Press  Ctrl+\ Ctrl+n  to leave terminal mode
  4. Use  j/k  to scroll through output
  5. Select some text with  v, yank with  y
  6. Paste it elsewhere with  p

===============================================================================
= LESSON 10: COMMAND-LINE WINDOW                                             =
===============================================================================

  Press  q:  to open a window showing your command history.
  You can edit any previous command and press Enter to run it.

    q:            open command-line window
    q/            open search history window
    Ctrl+f        from command-line mode (while typing :)

  In the command-line window:
    Edit text like any buffer
    Press Enter on a line to execute it
    :q to close

  ---> EXERCISE: Re-run a previous command.

  1. Press  q:  to open command history
  2. Navigate with j/k to find ":Tutor" or any previous command
  3. Press Enter to run it again

===============================================================================
= LESSON 11: VIM OPTIONS TOGGLING                                            =
===============================================================================

  You can toggle vim options on the fly with :set

    :set list!           toggle show whitespace
    :set number!         toggle line numbers
    :set relativenumber! toggle relative numbers
    :set spell!          toggle spell check
    :set wrap!           toggle line wrap
    :set hlsearch!       toggle search highlighting
    :set paste!          toggle paste mode (for pasting from outside)
    :set ignorecase!     toggle case sensitivity

  :set <option>?    show current value
  :set all          show all options

  ---> EXERCISE: Toggle some options.

  1. :set number!      (line numbers disappear)
  2. :set list!        (show tabs/spaces as characters)
  3. :set spell!       (typos get highlighted)
  4. :set hlsearch!    (toggle search highlights)

  Make yourself a quick macro to toggle what you use most.
  Our config already sets the important ones at startup.

===============================================================================
= LESSON 12: VIMSNIPPETS / FRIENDLY-SNIPPETS                                =
===============================================================================

  We have friendly-snippets installed. Snippets are text templates
  that expand with Tab.

  In INSERT mode, type a snippet trigger then press Tab.

  Common snippets:
    for + Tab       → for loop boilerplate
    if + Tab        → if statement
    fun + Tab       → function
    def + Tab       → Python function
    class + Tab     → class definition

  ---> EXERCISE: Try snippets.

  1. Open a new buffer:  :new
  2. Set filetype:  :set ft=javascript
  3. Type  for  then press Tab
  4. Type  if  then press Tab
  5. Type  fun  then press Tab

  Each trigger is language-specific. Try different filetypes.
  :set ft=python then try def, class, for
  :set ft=lua then try for, fun, if

===============================================================================
= LESSON 13: QUICKFIX LIST (COMPILATION ERRORS / GREP RESULTS)              =
===============================================================================

  The quickfix list collects locations (errors, search results).

    :make            run makeprg and collect errors
    :copen           open quickfix window
    :cclose          close quickfix window
    :cnext           go to next item
    :cprev           go to previous item
    :cfirst          go to first
    :clast           go to last
    :cnfile          go to next file
    :cpfile          go to previous file
    :cdo {cmd}       run command on every item in quickfix

  Our Snacks live grep can send matches to the quickfix list.
  Press  <leader>fg,  search, then  :copen  to see all results.

  ---> EXERCISE: Use quickfix with Snacks.

  1. Press  <leader>fg   (live grep)
  2. Type  "LESSON"  and press Ctrl-Q to send the matches
  3. Press  :copen  if the quickfix list is not already visible
  4. Press  j/k  to move, Enter to jump
  5. Press  :cclose  or  q  to close

===============================================================================
= LESSON 14: GITSIGNS (GIT INTEGRATION INLINE)                               =
===============================================================================

  Gitsigns shows git status right in the gutter and lets you
  navigate and stage hunks without leaving nvim.

    ]c              next hunk
    [c              previous hunk
    <leader>hs      stage hunk
    <leader>hr      reset hunk
    <leader>hp      preview hunk
    <leader>hb      blame current line (shows in a float)
    <leader>hd      diff current file against index

  The gutter shows:
    +  added lines
    ~  modified lines
    _  deleted lines

  Hover on a line and wait — git blame appears automatically.

  ---> EXERCISE: Try gitsigns on a git repo.

  1. Open any file in a git repo (e.g. a file in ~/.config/nvim/)
  2. Make an edit (add a blank line or change something)
  3. You'll see  ~  appear in the gutter
  4. Press  ]c  to jump to your hunk
  5. Press  <leader>hp  to preview the diff
  6. Press  <leader>hs  to stage the hunk
  7. Hover on a line and wait for blame

===============================================================================
= LESSON 15: TODO-COMMENTS (FIND ALL YOUR FIXMES)                            =
===============================================================================

  Highlights TODO, FIXME, HACK, NOTE, WARNING in your code
  and lets you list them all with one key.

    <leader>xt    open todo list in Trouble window

  Colors:
    TODO      blue
    FIXME     red
    HACK      orange
    NOTE      yellow
    WARNING   red

  ---> EXERCISE: Find all TODOs and FIXMEs.

  1. Press  <leader>xt  to open the todo list
  2. Navigate with j/k
  3. Press Enter to jump to a todo
  4. Press q to close

  Try it now — there are TODOs and FIXMEs in our config files:

===============================================================================
= LESSON 16: KEY MAPPING (HOW OUR SETUP WORKS)                              =
===============================================================================

  You've been using our keymaps. Here's how they work so you
  can make your own:

    vim.keymap.set("n", "<leader>ff", function() Snacks.picker.files() end)

    Mode:    "n" = normal, "i" = insert, "v" = visual, "x" = select
    Key:     <leader> = Space, <C- = Ctrl, <M- = Alt, <S- = Shift
    Action:  what happens (can be a string or Lua function)

  ---> EXERCISE: Create your own mapping.

  1. Press  :  then type:
     :lua vim.keymap.set("n", "<leader>hw", '<cmd>echo "hello world"<CR>')
  2. Press Enter
  3. Press  Space h w  → you'll see "hello world"

  This only lasts for this session. To make it permanent,
  add it to a plugin file in ~/.config/nvim/lua/plugins/

===============================================================================
= LESSON 17: ADVANCED WORKFLOWS                                             =
===============================================================================

  --- Quick substitute across a project ---
    <leader>fg         → search for pattern
    :copen             → open quickfix list
    :cdo s/old/new/gc  → replace in ALL files in quickfix
    :cdo update        → save all changed files

  --- Compare git versions ---
    nvim -d file.py          diff two versions
    :Gdiff or :DiffviewOpen  (if plugins installed)

  --- Open a file at a specific line ---
    nvim file.py:42          from terminal

  --- Jump to last position on file open ---
    '`"` in viminfo restores cursor. Our config should handle this.
    If not, add to init.lua:
      vim.api.nvim_create_autocmd("BufReadPost", {
        callback = function()
          local mark = vim.api.nvim_buf_get_mark(0, '"')
          if mark[1] > 1 and mark[1] <= vim.fn.line("$") then
            vim.fn.cursor(mark[1], mark[2])
          end
        end,
      })

  --- Run formatter on save ---
  Add to lsp.lua:
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-format", { clear = true }),
      callback = function(args)
        vim.api.nvim_create_autocmd("BufWritePre", {
          buffer = args.buf,
          callback = function()
            vim.lsp.buf.format({ async = false })
          end,
        })
      end,
    })

===============================================================================
= TIER 4: THINGS TO LEARN WHEN YOU'RE COMFORTABLE                           =
===============================================================================

  Once you've used vim daily for a month, look into:

    :help user-manual     read the actual vim manual
    :help key-notation    understand key syntax
    :help motion.txt      all motion commands
    :help object.txt      all text objects
    :help registers       register deep dive
    :help quickfix        quickfix full docs
    :help diff            diff mode details

  Plugins you might want later:
    harpoon           quick file switching
    snacks.nvim       dashboard, picker, notifier
    diffview.nvim     git diff viewer
    gitsigns.nvim     git blame/signs inline
    neotest           test runner integration
    trouble.nvim      diagnostics list

===============================================================================
= FINAL WORDS                                                                =
===============================================================================

  You now know more than most vim users. The real skill isn't
  knowing the commands — it's having them in your fingers.

  The goal: you're editing code and you don't *think* about the keys.
  You think about the code. The keys happen automatically.

  That takes time. A few weeks of daily use. But every time you
  use a new technique from this tutor, it gets faster.

  When you're ready, the vim built-in help is your next teacher.
  :help is a rabbit hole. Dive in.

  ~   :Tutor2    to reopen this
  ~   :Tutor2Reset  to reset exercises
  ~   :Tutor1    to go back to basics
