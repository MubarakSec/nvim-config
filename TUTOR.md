# 🚀 MODERN NEOVIM: THE PATH TO MASTERY 🚀

Welcome, Developer. This isn't just a text editor; it's a completely different way to interact with your code. Your goal is to complete all exercises and defeat the Final Boss at the end.

> **HOW TO PLAY:**
> 1. Move down using `j` (never touch the arrow keys or mouse).
> 2. Perform the actions in the `[ 🎯 EXERCISE ]` blocks.
> 3. Check off the boxes `[ ]` when you succeed by pressing `rx` while hovering over the space (this replaces the space with an 'x'!).
> 4. To reset this file if you mess up, type `:Tutor1Reset`

---

## 🕹️ LEVEL 1: THE CORE MOVEMENT

In Neovim, we keep our fingers on the home row. It feels weird at first, but it becomes lightning fast.

- `h` (Left) | `j` (Down) | `k` (Up) | `l` (Right)
- `w` (Jump forward by word) | `b` (Jump backward by word)
- `0` (Start of line) | `$` (End of line)

### [ 🎯 EXERCISE 1.1: The Checkbox Trick ]
Move your cursor inside the brackets below. Press `rx` to check the box!
- [x] I have successfully checked this box without using the mouse!

### [ 🎯 EXERCISE 1.2: Word Jumping ]
Place cursor on the first word. Press `w` repeatedly to jump forward, then `b` to jump back.
`apple` `banana` `cherry` `date` `elderberry` `fig` `grape`
- [c]I can jump word by word.

---

## ⚡ LEVEL 2: TELEPORTATION (Flash.nvim)

Why walk when you can teleport? You have the `flash.nvim` superpower installed.

- `s` (Search/Teleport): Press `s`, type 2 letters of any word on screen. Labels will appear. Type the label to jump instantly!

### [ 🎯 EXERCISE 2.1: The Sniper Jump ]
You want to jump to the word "Target" below.
Press `s` then type `Ta`. Look at the label shown on the word "Target", and press that key.
`strawberry` `blueberry` `Target` `pineapple` `watermelon` `peach`
- [x] I teleported successfully!

---

## 🧠 LEVEL 3: MODAL EDITING (The Vim Mindset)

You start in **NORMAL** mode (for navigating and commands). To type text, enter **INSERT** mode. ALWAYS return to NORMAL mode (`Esc`) when done typing.

- `i` (Insert before cursor)
- `a` (Append after cursor)
- `A` (Append at the very end of the line)
- `o` (Create a new line below and insert)

### [ 🎯 EXERCISE 3.1: Appending ]
Move cursor to the line below. Press `A`, type " is awesome!", and press `Esc`.
`Neovim Is awesome`
- [x] I appended text and pressed Esc.

### [ 🎯 EXERCISE 3.2: New Lines ]
Move cursor to this line. Press `o`, type "I created this line!", and press `Esc`.
- [x] I created a new line using `o`.
I typed this line 

---

## 🗣️ LEVEL 4: THE GRAMMAR OF VIM

Vim is a language. You write sentences: **[VERB] + [MODIFIER] + [OBJECT]**

**VERBS:**
- `d` (Delete)
- `c` (Change: delete and enter Insert mode)
- `y` (Yank / Copy)

**MODIFIERS:**
- `i` (Inside: ignores brackets/quotes)
- `a` (Around: includes brackets/quotes)

**OBJECTS:**
- `w` (word) | `"` (quotes) | `(` (parentheses) | `{` (curly braces)

### [ 🎯 EXERCISE 4.1: Change Inside ]
Place cursor anywhere inside the quotes below. Press `ci"`, type `Neovim`, and press `Esc`.
We are learning `"Neovim"` today.
- [x] I changed the text inside the quotes instantly.

### [ 🎯 EXERCISE 4.2: Structural Deletion ]
Place cursor on the word "". Press `daw` (delete around word) to delete it and its space.
Keep the clean text and delete from here.
- [x] I deleted the word without pressing backspace.

### [ 🎯 EXERCISE 4.3: Annihilate the Block ]
Place cursor anywhere inside the curly braces below. Press `di{` to delete everything inside!
```dart
void uselessFunction() {
}
```
- [x] I emptied the function instantly with `di{`.

---

## 🪄 LEVEL 5: THE SURROUND SUPERPOWER

You have `nvim-surround`. You can manipulate quotes/brackets without entering Insert mode!

- `ysiw"` (Wrap word with double quotes) -> Think: "You Surround Inner Word with quotes"
- `ds[` (Delete surrounding square brackets)
- `cs"'` (Change surrounding double quotes to single quotes)

### [ 🎯 EXERCISE 5.1: Wrapping ]
Place cursor on the word `wrap`. Press `ysiw]`.
Let's [wrap] this word in brackets.
- [x] I wrapped the word successfully.

### [ 🎯 EXERCISE 5.2: Change Surroundings ]
Place cursor inside the double quotes. Press `cs"'` to change them to single quotes.
Let's change 'double quotes' to single quotes.
- [x] I changed the quotes.

---

## 🔁 LEVEL 6: THE MAGIC DOT

The `.` (dot) command repeats your LAST change. It is pure magic.

### [ 🎯 EXERCISE 6.1: Repetition ]
Replace "new" with "new" on the three lines below:
1. Put cursor on the first "old", press `ciw`, type `new`, press `Esc`.
2. Teleport or move to the next "old", press `.`.
3. Move to the last "new", press `.`.

`This is an new function.`
`This is an new class.`
`This is an new design.`
- [x] I used the dot command to save time.

---

## 🔍 LEVEL 7: FUZZY FINDING & CODE ACTIONS

Your project is at your fingertips.
- `Space + f + f` (Find files)
- `Space + c + s` (Find symbols/functions in current file)
- `Space + c + a` (Code Actions - e.g., Wrap Flutter Widget)
- `Shift+H` / `Shift+L` (Cycle between open files)

### [ 🎯 EXERCISE 7.1: Symbol Search ]
Press `<leader>cs`, then use `/BOSS` to find the boss battle section. Press `q` to close the outline.
- [x] I searched for a symbol.

---

# 🐉 THE FINAL BOSS: THE MESSY FLUTTER WIDGET 🐉

Combine everything. Do this without touching the mouse or arrow keys.
Try to do it as fast as possible!

**YOUR MISSION:**
1. Teleport to `old_title` (use `s`). Change it to `"Home"` (use `ciw`, type "Home").
2. Teleport to `red`. Change it to `blue` (use `ciw`).
3. Teleport to `padding_val`. Wrap it in single quotes (use `ysiw'`).
4. Teleport inside the `uselessFunction()` body. Delete its contents (use `di{`).
5. Save the file (`:w`) and watch Neovim auto-format everything!

```dart
Widget build(BuildContext context) {
  return Container(
    child: Text("home"),
    color: blue,
    padding: 'padding_val',
  );
}

void uselessFunction() {
}
```

### 🏆 ACHIEVEMENT UNLOCKED: NEOVIM INITIATE
If you completed the boss battle, check this final box using `rx`:
- [x] I DEFEATED THE BOSS!

===============================================================================
Congratulations! You are no longer writing code; you are editing code at the
speed of thought.

Do this tutor once a day for 7 days. By day 7, VS Code will feel painfully
slow to use.

Press `:q` to exit.
===============================================================================
