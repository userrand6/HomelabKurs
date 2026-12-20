---
up: "[[Übersicht]]"
tags: []
---
## Recources

https://vim-adventures.com
https://www.vim.page/vim-commands-cheat-sheet

## Marek Basics

### Find and replace
https://linuxize.com/post/vim-find-replace/
:%s/old/new/gic
:.,$/old/new/gic

:.,$s/Truenas/new/gic

g: replace all occurrences | i: case insensitive | c: confirm

### New line
o O ^j : before, after, during insert mode
i Enter esc: inside line

## Delete
	J : line break
	k$ J : linebreak in front
### Copy/ paste:

y : yank (copy) selection
p or P : paste before/ after cursor
## GPT Basics
## 🔄 Modes

- `i` – _Insert mode_
- `Esc` – _Normal mode_
- `v` – _Visual mode_
- `:` – _Command-line mode_
    

---

## 📄 File Operations

- `:w` – Save file
- `:q` – Quit
- `:wq` or `ZZ` – Save and quit
- `:q!` – Quit without saving
    

---

## 🧭 Navigation

- `h` – Left
- `j` – Down
- `k` – Up
- `l` – Right
- `w` – Next word
- `b` – Previous word
- `0` – Start of line
- `^` – First non-blank of line
- `$` – End of line
- `gg` – Top of file
- `G` – Bottom of file
- `:n` – Go to line `n`
    

---

## 🔍 Search

- `/pattern` – Search forward
- `?pattern` – Search backward
- `n` – Repeat search
- `N` – Repeat search in opposite direction

---

## ✂️ Editing

- `x` – Delete character
- `dd` – Delete line
- `yy` – Copy line (yank)
- `p` – Paste after cursor
- `P` – Paste before cursor
- `u` – Undo
- `Ctrl + r` – Redo

---

## ✏️ Text Manipulation

- `cw` – Change word
- `ciw` – Change inner word
- `C` – Change to end of line
- `r<char>` – Replace character
- `.` – Repeat last change

---

## 📋 Visual Mode

- `v` – Start visual selection
- `V` – Line-wise visual mode
- `Ctrl + v` – Block visual mode
- `y` – Yank selection
- `d` – Delete selection
- `>` – Indent
- `<` – Unindent


## Advanced stuff




