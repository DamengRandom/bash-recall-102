# bash-recall-102

My personal Bash / shell study notes: quick recall of everyday commands, with runnable examples in [`examples/`](examples/).

## Contents

1. [mv: rename or "delete" a file](#1-mv-rename-or-delete-a-file)
2. [rm: remove files by pattern](#2-rm-remove-files-by-pattern)
3. [alias](#3-alias)
4. [Hidden files](#4-hidden-files)
5. [cd -](#5-cd--)
6. [grep basics](#6-grep-basics)
7. [`>` overwrite](#7--overwrite)
8. [`>>` append](#8--append)
9. [grep -i](#9-grep--i)
10. [grep -o](#10-grep--o)
11. [Piping into grep](#11-piping-into-grep)
12. [Multiple pipes](#12-multiple-pipes)
13. [less / more](#13-less--more)
14. [man, help, type](#14-man-help-type)
15. [compgen -b](#15-compgen--b)
16. [$PATH](#16-path)
17. [Common $VARs](#17-common-vars)
18. [Set & unset your own variable](#18-set--unset-your-own-variable)
19. [Command substitution](#19-command-substitution)
20. [vim](#20-vim)
21. [chmod & shebang](#21-chmod--shebang)
22. [for loop](#22-for-loop)

---

### (1). mv: rename or "delete" a file

```bash
mv lesson-44.txt lesson-4.txt # Rename a file
mv lesson-4.txt lesson-3.txt  # Delete a file: lesson-3.txt file already existed
# what will happen is lesson-3.txt will be deleted, and lesson-4.txt file will become the new lesson-3.txt file !!!
# Output will be inside lesson-3.txt file, will shown lesson-4 text
# PLEASE BE VERY CAREFUL of using `mv` command (File could be deleted) !!!
```

See [`examples/lesson-3.txt`](examples/lesson-3.txt): it starts with `lesson-4` for exactly this reason.

### (2). rm: remove files by pattern

```bash
rm lesson-*.txt # what will happen: lesson-3.txt and lesson-4.txt files will be removed all together ~
# A more elegant command:
rm -i lesson*   # we will be asked to delete the specific file
# Eg:
# λ MacBookPro bash-101 → rm -i lesson*
# remove lesson-3.txt? n # means, not remove lesson-3.txt file
```

### (3). alias

Create your own shortcut for a command:

```bash
alias rm='rm -i' # later on rm command by default will have -i parameter rm = rm -i now
```

### (4). Hidden files

On Mac (and Linux), a file whose name starts with a dot is hidden:

```bash
touch .file.txt # a hidden file created
ls -a           # we can show all files including hidden files
```

### (5). cd -

`cd -` → go to the last directory you were in.

### (6). grep basics

Search & read a certain pattern of contents:

```bash
grep '^damon$' /usr/share/dict/words
```

`^` means "starts with", `$` means "ends with". So this finds lines that are exactly `damon` in `/usr/share/dict/words`.

### (7). `>` overwrite

```bash
echo hello > file.txt
cat file.txt # → hello
```

### (8). `>>` append

```bash
echo world >> file.txt
cat file.txt
# hello
# world
```

Then:

```bash
$ grep o file.txt
hello
world
```

### (9). grep -i

Find text ignoring case:

```bash
$ grep -i hello file.txt
hello
HELLO
```

### (10). grep -o

Print only the exact matching part:

```bash
$ grep -io '^he.' file.txt
hel
HEL
```

### (11). Piping into grep

```bash
$ cat file.txt | grep hello
hello
```

### (12). Multiple pipes

```bash
$ cat /usr/share/dict/words | grep -i dave | grep i
cadaveric
cadaverine
cadaverize
```

### (13). less / more

```bash
less /usr/share/dict/words
```

`less` is a text viewer for Linux/Unix. When a file is long it shows it one page at a time instead of flooding the screen. Scroll with the arrow keys or Page Up / Page Down, type `/` to search, press `q` to quit. `more` is similar, but I prefer `less`.

```bash
cat /usr/share/dict/words | grep dave | less # Using grep together with less and we will get all dave related search results
# Eg:
# cadaver
# cadaveric
# cadaverine
# cadaverize
# cadaverous
# ...
# davenport
```

### (14). man, help, type

```bash
man less  # To get all less commands related information
man man   # find all arguments available for man command
# Similar like help command
help echo
# Or a better / shorter one:
type ls
# Output will be: ls is an alias for ls -G
# Better use type command more, because it tells us how to use a bash command so quickly
type -a compgen # list down where command comes from
# compgen is a shell function from ~/google-cloud-sdk/completion.zsh.inc
```

### (15). compgen -b

List all builtin commands:

```bash
compgen -b >> builtin.txt
```

Output example: [`examples/builtin.txt`](examples/builtin.txt) (generated from zsh, so it includes zsh builtins).

### (16). $PATH

```bash
echo $PATH | tr : '\n'
# tr means translate: replace each ':' with a new line '\n'
# | : pipe, makes the long output readable
```

### (17). Common $VARs

```bash
$PATH     # environment variable file paths
$USER     # same like command whoami
$SHELL    # path to the current user's default login shell
$HOSTNAME # read the hostname of the computer
$MACHTYPE # read the machine type
```

### (18). Set & unset your own variable

```bash
# We can set our own $OWN
name=damon
echo $name

# for unset:
unset name # so we just unset variable `$name`
```

### (19). Command substitution

Backquotes `` `cmd` `` or `$(cmd)` run a command and capture its output:

```bash
# older syntax
thing=`uname -a` # uname -a -> prints all system info: kernel name, hostname, kernel release, kernel version, machine hardware, processor, hardware platform, and OS
# newer syntax
thing=$(uname -a)
echo "$thing"
```

See [`examples/script.sh`](examples/script.sh).

### (20). vim

| Key | What it does |
|-----|--------------|
| `i` | insert mode, press before editing the file |
| `ESC` | leave insert mode |
| `:wq` | save and exit (`w` = write, `q` = quit) |
| `dd` | delete the current line |
| `yy` | copy the current line |
| `p` | paste |
| `o` | open a new line below |
| `shift o` (`O`) | open a new line above the current line |

```bash
vim script.sh  # create a new script.sh shell script file
bash script.sh # run it
```

### (21). chmod & shebang

```bash
chmod +x script.sh  # +x gives the file executable permission
chmod 755 script.sh # same thing

#!/usr/bin/env bash or #!/bin/bash # don't forget to put this `Shebang` on top of your bash script
# Purpose: tell the system to use bash to run this script
```

### (22). for loop

```bash
#!/bin/bash

for thing in foo bar baz bat; do # for loop syntax
	echo "thing is $thing"
done

bash -n ./loop.sh # bash -n checks the script for syntax errors without running it
echo "Error occurred counter: $?" # $? is the exit status of the last command
```

See [`examples/loop.sh`](examples/loop.sh).

---

## examples/

| File | What it shows |
|------|---------------|
| [`hello.sh`](examples/hello.sh) / [`greet.sh`](examples/greet.sh) | Minimal script with a shebang |
| [`script.sh`](examples/script.sh) | Variables + command substitution |
| [`loop.sh`](examples/loop.sh) | for loop, `bash -n`, `$?` |
| [`lesson-3.txt`](examples/lesson-3.txt) | vim cheatsheet (and the `mv` overwrite lesson) |
| [`builtin.txt`](examples/builtin.txt) | Output of `compgen -b` |
