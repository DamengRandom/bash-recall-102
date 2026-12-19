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
23. [read -p: input from terminal](#23-read--p-input-from-terminal)
24. [if statement](#24-if-statement)
25. [Functions](#25-functions)
26. [Double vs single quotes](#26-double-vs-single-quotes)
27. [read -r](#27-read--r)
28. [Special variables: `$#` and `$@`](#28-special-variables--and-)
29. [case (switch)](#29-case-switch)
30. [Arrays](#30-arrays)
31. [IFS](#31-ifs)
32. [Command substitution runs in a subshell](#32-command-substitution-runs-in-a-subshell)
33. [Arithmetic expansion](#33-arithmetic-expansion)
34. [Process substitution](#34-process-substitution)
35. [sed](#35-sed)
36. [awk](#36-awk)
37. [find](#37-find)
38. [set](#38-set)
39. [Debugging: bash -x, -n, -u, shellcheck](#39-debugging-bash--x--n--u-shellcheck)
40. [time](#40-time)
41. [Import a library: source / .](#41-import-a-library-source--)
42. [Brackets vs curly braces](#42-brackets-vs-curly-braces)
43. [return codes and stdout / stderr](#43-return-codes-and-stdout--stderr)
44. [Parameter expansion](#44-parameter-expansion)
45. [Glob](#45-glob)
46. [Brace expansion](#46-brace-expansion)
47. [printf](#47-printf)
48. [Regex with BASH_REMATCH](#48-regex-with-bash_rematch)
49. [mapfile / readarray](#49-mapfile--readarray)
50. [Single vs double square brackets](#50-single-vs-double-square-brackets)
51. [Compare numbers with -gt](#51-compare-numbers-with--gt)
52. [ANSI colours](#52-ansi-colours)
53. [Customised .bashrc](#53-customised-bashrc)
54. [Readline shortcuts](#54-readline-shortcuts)
55. [Bash pitfalls](#55-bash-pitfalls)
56. [Alias with arguments: use a function](#56-alias-with-arguments-use-a-function)

---

### (1). mv: rename or "delete" a file

```bash
mv lesson-44.txt lesson-4.txt # Rename a file
mv lesson-4.txt lesson-3.txt  # Delete a file: lesson-3.txt file already existed
# what will happen is lesson-3.txt will be deleted, and lesson-4.txt file will become the new lesson-3.txt file !!!
# Output will be inside lesson-3.txt file, will shown lesson-4 text
# PLEASE BE VERY CAREFUL of using `mv` command (File could be deleted) !!!

mv case.sh conditional.sh loop.sh done/ # move multiple files into one folder (the last argument)
mv * done/ # move everything into the done folder (mv also complains that it cannot move done into itself, the rest is still moved)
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
# cadaverously
# cadaverousness
# daven
# davenport
# daver
# daverdy
```

### (14). man, help, type

```bash
man less  # To get all less commands related information
man man   # find all arguments available for man command
man ls | grep file | wc -l    # wc -l counts LINES: how many lines of `man ls` contain "file"
man ls | grep -o file | wc -l # grep -o puts each match on its own line, so this counts every occurrence
# Similar like help command
help echo # help is a bash builtin (zsh doesn't have it, use run-help there)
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

`$PATH` is the list of directories (separated by `:`) the shell searches, in order, when you type a command.

```bash
echo $PATH | tr : '\n'
# tr means translate: replace each ':' with a new line '\n'
# | : pipe, sends the output of echo into tr

# Create a script file with executable permission in one line
echo '#!/usr/bin/env bash' > set.sh && chmod +x set.sh # single quotes stop ! from being expanded

# $'' is ANSI-C quoting: it turns escapes like \n, \t, \v into the real characters
echo $'foo\vbar' # \v = vertical tab: moves down one line but keeps the column
# foo
#    bar
```

### (17). Common $VARs

```bash
$PATH     # directories searched for commands
$USER     # same like command whoami
$SHELL    # path to the current user's default login shell
$HOSTNAME # read the hostname of the computer (bash; in zsh use $HOST)
$MACHTYPE # read the machine type
```

### (18). Set & unset your own variable

```bash
# We can set our own $OWN
name=damon
echo $name

# for unset:
unset name # so we just unset variable `$name`

# nested $() command substitution
echo $(echo $(whoami))
```

### (19). Command substitution

Backquotes `` `cmd` `` or `$(cmd)` run a command and capture its output:

```bash
# older syntax
thing=`uname -a` # uname -a -> prints all system info: kernel name, hostname, kernel release, kernel version, machine hardware, processor, hardware platform, and OS
# newer syntax
thing=$(uname -a)
echo "$thing"

# nested command execution: backquotes must be escaped to nest, $() doesn't need it
echo `echo \`whoami\``
echo $(echo $(whoami)) # same thing, easier to read
```

See [`examples/script.sh`](examples/script.sh).

### (20). vim

| Key | What it does |
|-----|--------------|
| `i` | insert mode, press before editing the file |
| `ESC` | leave insert mode |
| `:wq` | save and exit (`w` = write, `q` = quit) |
| `:qa!` | force quit everything without saving |
| `dd` | delete the current line |
| `yy` | copy the current line (`y` alone waits for a motion, or copies the visual selection) |
| `p` | paste |
| `o` | open a new line below (and enter insert mode) |
| `shift o` (`O`) | open a new line above the current line |
| `shift v` (`V`) | visual line mode: select whole lines (then `y` copy / `d` delete) |
| `shift a` (`A`) | jump to the end of the **line** and enter insert mode |
| `0` | go to the beginning of the line |
| `gg` | go to the top of the file |
| `shift g` (`G`) | go to the end of the file |

More: [Vim graphical cheat sheet](https://github.com/eiger3970/vim-stuff/blob/main/Vim%20graphical%20cheat%20sheet.pdf).

```bash
vim script.sh  # create a new script.sh shell script file
bash script.sh # run it
```

### (21). chmod & shebang

```bash
chmod +x script.sh  # +x gives the file executable permission
chmod 755 script.sh # sets exactly rwxr-xr-x (+x only adds x and keeps the other bits)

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

### (23). read -p: input from terminal

```bash
read -p 'Enter your name: ' name
echo "Hello $name"

# or pipe the input in instead of typing it:
echo Damon | ./hello.sh # same result

# or take it as an argument:
name=$1 # no spaces around `=` in an assignment
echo "Hello $name"
./hello.sh Damon # same result (if hello.sh reads $1)
```

See [`examples/hello.sh`](examples/hello.sh).

### (24). if statement

```bash
if [[ -n $1 ]]; then # -n: string is not empty
	name=$1
else
	read -p 'Enter your name: ' name
fi

echo "Hello $name"
```

More tests (`==`, `!=`, `-f` file exists) plus `while` / `until` loops: [`examples/conditional.sh`](examples/conditional.sh). See also [`examples/greet.sh`](examples/greet.sh).

### (25). Functions

```bash
greet() {
	local name=$1 # local: the variable only exists inside this function
	echo "Hello from function call: $name"
}

for name in "$@"; do
	greet "$name"
done
```

See [`examples/greeter.sh`](examples/greeter.sh): it also captures a function's output with `` var=`greet damon` `` and checks `$?` (the function's `return` status).

### (26). Double vs single quotes

`""` expands variables: `"$var"` gives the value. `''` keeps everything literal: `'$var'` prints `$var`.

```bash
name=damon
echo "Hi $name" # Hi damon
echo 'Hi $name' # Hi $name
```

### (27). read -r

```bash
read -r foo # -r: do not treat backslashes (\) as escape characters
echo "$foo"

# λ MacBookPro bash-101 → ./read-input.sh
# Hello\nWorld   <- typed
# Hello\nWorld   <- printed as-is (without -r you'd get: HellonWorld)

# Or use a while loop to read each line of input:
while read -r line; do
	echo "Line of contents: $line"
done
# Then run:
cat /usr/share/dict/words | ./read-input.sh # loops over each line
# this is much slower than grep
# eg: cat /usr/share/dict/words | grep dave | less
```

See [`examples/read-input.sh`](examples/read-input.sh).

### (28). Special variables: `$#` and `$@`

- `$#`: how many arguments were given (eg: in an `if` check)
- `$@`: **all the arguments** passed to the script or function (eg: in a `for` loop, always quoted: `"$@"`)
- `$*`: all the arguments too, but `"$*"` joins them into **one** string (separated by the first character of `IFS`, a space by default)

```bash
# ./args.sh one "two three"
for a in "$@"; do echo "[$a]"; done # [one] [two three]  -> 2 items
for a in "$*"; do echo "[$a]"; done # [one two three]    -> 1 item
```

### (29). case (switch)

```bash
#!/bin/bash

s=$1

case "$s" in
	damon)
		echo hi damon
		;;
	mate | pal | z*) # | means "or", z* means anything starting with z
		echo wow, cheers mate ~
		;;
	man)
		echo man man man
		;;
	*) echo Oops, bad input detected ..;; # default
esac
```

See [`examples/case.sh`](examples/case.sh).

### (30). Arrays

```bash
#!/usr/bin/env bash

first_array=(foo bar baz 'a string is one element because it is quoted') # space separated, NO commas
echo "${first_array[0]}"
echo "${first_array[1]}"
echo "${first_array[2]}"

idx=${1:-0} # first argument, default 0
echo "idx: ${first_array[$idx]}"

second_array=("${first_array[@]}" "new element for second array")
second_array+=(buddy damon)

for item in "${second_array[@]}"; do # "${arr[@]}" keeps quoted elements as one item
	echo "item is: $item"
done

echo "Second array length: ${#second_array[@]}" # 7

# Associative array (key/value), needs bash 4+
declare -A arr
arr[key1]=1
arr[k2]=2

echo "${arr[key1]}"
echo "${arr[k2]}"
echo "All keys: ${!arr[*]}"
echo "All values: ${arr[*]}" # key order is not guaranteed

for key in "${!arr[@]}"; do
	value=${arr[$key]} # remember the $ in $key, otherwise the key can't be read
	echo "Read $key=$value"
done

# Some basic array operations (they change every element, the array itself is not modified):
words=(foo bar baz)

printf '%s\n' "${words[@]//a/o}" # replace every a with o
# foo
# bor
# boz
printf '%s\n' "${words[@]%z}" # remove z from the END of each element
# foo
# bar
# ba
printf '%s\n' "${words[@]#b}" # remove b from the BEGINNING of each element
# foo
# ar
# az
(IFS=_; echo "${words[*]}") # join into one string: foo_bar_baz
```

> **macOS gotcha:** `/bin/bash` on macOS is bash 3.2, so `declare -A` fails with `declare: -A: invalid option`. Fix: `brew install bash`, then use `#!/usr/bin/env bash` (a `#!/bin/bash` shebang always picks the old one). Note `bash -r` is *not* a refresh command: it starts a restricted shell. To refresh zsh's command cache use `rehash`.

See [`examples/index-array.sh`](examples/index-array.sh).

### (31). IFS

`IFS` (Internal Field Separator): its first character is used to join `"${arr[*]}"` / `"$*"` (and it also controls word splitting).

```bash
first_array=(foo bar baz)

IFS=,
echo "array is: ${first_array[*]}"
# array is: foo,bar,baz  # all elements joined with , (no spaces)
```

Changing `IFS` globally affects the rest of the script. Keep it local, eg inside a subshell: `(IFS=,; echo "${first_array[*]}")`.

### (32). Command substitution runs in a subshell

```bash
i=5

my-func() {
	i=6
	echo hi
}

thing=$(my-func) # This is command substitution

echo "thing is $thing" # thing is hi
echo "i is $i" # 5: $(...) runs my-func in a subshell (a copy of the shell), so i=6 is thrown away

my-func      # a normal function call runs in the current shell
echo "i is $i" # 6
# One word: a function call can modify global variables, command substitution cannot !!!
```

See also [`examples/char-by-char.sh`](examples/char-by-char.sh): `${#str}` (length) and `${str:i:1}` to loop over a string one character at a time.

### (33). Arithmetic expansion

```bash
#!/usr/bin/env bash

thing=$(( 1+1 )) # double brackets means arithmetic expression
echo "$thing result in arithmetic way" # 2

a=2
b=3
echo "Result in variable format: $(( $a ** $b ))" # 8: 2 to the power of 3 ($ is optional inside (( )))

c=4
echo "C++ $(( c++ ))" # still 4: c++ returns the old value first, then c becomes 5

d=5
echo "Result shift to left: $(( d<<=5 ))" # 160: 5 * 2^5 = 5 * 32 (and d is now 160)

e=6
echo "Multiply: $(( e *= 7 ))" # 42

f=8
echo "Result shift to the right side example: $(( f>>=9 ))" # 0
# We are shifting 8 to the right by 9 positions:
# 8 ÷ 2^9 = 8 ÷ 512 = 0.015625. Bash only does integers, it drops the decimal -> 0

g=10
h=11
(( max = g > h ? g : h ))
echo "Ternary operator in bash, max=$max" # 11

i=012
echo "$i"       # 012 (just a string)
echo "$(( i ))" # 10 !!! a leading 0 means octal inside (( )): 012 = 1*8 + 2

j=13
k=0
while ((k < j)); do
	echo "K is: $k" # 0 .. 12
	((k++)) # plus 1
done
```

See [`examples/arithmetic-expression.sh`](examples/arithmetic-expression.sh).

### (34). Process substitution

`<(cmd)` turns the output of a command into a file name (eg `/dev/fd/63`) that other commands can read.

```bash
#!/usr/bin/env bash

words_count=$(grep -c d /usr/share/dict/words) # -c counts matching lines
echo "Total words from current file $words_count"

i=0
while read -r word; do
	echo "$word"
	((i++))
done < <(grep d /usr/share/dict/words) # <(...) this is the process substitution
echo "Found $i words" # same number as words_count

# Why not `grep d ... | while read`? A pipe runs the loop in a subshell, so i would still be 0 here.

echo <(uname) # /dev/fd/63 -> the file name
cat <(uname)  # Darwin     -> the content
```

See [`examples/process-substitution.sh`](examples/process-substitution.sh).

### (35). sed

```bash
# sed syntax is: sed 's/old_text/new_text/'   (only the FIRST match on each line)
echo "Thanks to damon, who is a great person" | sed 's/damon/Mr X/'
# Thanks to Mr X, who is a great person

# Also can be used for print certain line of contents
sed -n '10,20p' file.txt # print file.txt from line 10 to 20

# Can also be used for masking info, /g = every match on the line:
echo "My phone is 123-4567" | sed 's/[0-9]/#/g' # My phone is ###-####
```

### (36). awk

A command line version of Excel / Google Sheets: it splits each line into columns `$1`, `$2`, ...

```bash
# Basic Syntax is: awk '{ action }' file
# users.txt:
# Alice 25 Engineering
# Bob 30 Marketing
# Charlie 28 Sales

awk '{print $1}' users.txt
# Alice
# Bob
# Charlie

awk '{print $1 " - " $3}' users.txt # make a custom format for texts
# Alice - Engineering
# Bob - Marketing
# Charlie - Sales

awk '$2 > 27 {print $1, $2}' users.txt # find users who are older than 27
# Bob 30
# Charlie 28

awk '{print NR, $1}' users.txt # NR = number of the record (line number)
# 1 Alice
# 2 Bob
# 3 Charlie

# -F sets the separator (whitespace is already the default; eg use -F , for CSV)
awk -F ' ' '{print $3}' users.txt | sort | uniq -c # uniq -c counts repeated lines (sort first)
#   1 Engineering
#   1 Marketing
#   1 Sales
```

See [`examples/sed-awk.sh`](examples/sed-awk.sh) (with [`users.txt`](examples/users.txt) and [`users.csv`](examples/users.csv) for `-F ','`).

### (37). find

```bash
find .                          # find all files and folders in current directory (recursive)
find . -type f                  # find only files
find . -type d                  # find only directories
find . -type f | wc -l          # how many files exist in current directory
find . -type f -name '*.txt' | wc -l # how many txt files exist in current directory
find . -type f -name '*.txt' -exec echo Hi I have found file: {} ';' # run a command for each txt file, {} = the file name
```

### (38). set

```bash
set -x # print each command before running it (same as bash -x), great for debugging
set -u # using a variable that hasn't been defined throws an error immediately
set -e # errexit: exit when a command fails (not for commands tested by if / while / && / ||)
set -H # enables history expansion with ! (already on in an interactive shell, off in scripts)
echo hello
echo !! # !! = the previous command, so this runs: echo echo hello

# common "strict mode" at the top of a script:
set -euo pipefail # pipefail: a pipe fails if any command in it fails, not just the last one
```

See [`examples/set.sh`](examples/set.sh) (`set -x` output).

### (39). Debugging: bash -x, -n, -u, shellcheck

```bash
bash -x script.sh # print out each line as it is executed (really good bash debugger !!!)
PS4='[debug]: ' bash -x set.sh # PS4 = the prefix printed before each traced line, eg: [debug]
bash -n script.sh # syntax check only, does NOT run the script !!!
bash -u script.sh # run the script, but stop with an error when an undefined variable is used
shellcheck script.sh # static checker: reports bugs and bad practices (install: brew install shellcheck)
```

### (40). time

```bash
# time shows how long a command took (real = wall clock, user/sys = CPU time)
time find . -type f -name '*.txt' -exec echo Hi I have found file: {} ';'
```

### (41). Import a library: source / .

```bash
# Using source to do import work: runs the file in the CURRENT shell, so its functions/variables become available
source ./lib/greetings.sh
# Or using dot (same thing)
. ./lib/greetings.sh

# Error handling:
source ./lib/greetings.sh || exit 1

# Bash 5.3+ only: -p gives the directories to search (colon separated, like PATH)
libdirs=./lib
. -p "$libdirs" greetings.sh || exit 1

# Inside the library: run code only when the file is executed directly, NOT when it is sourced
# (return only works in a function or a sourced file, so it fails when run directly)
if ! (return 2>/dev/null); then
	func_call arg1
fi
```

See [`examples/lib-import.sh`](examples/lib-import.sh) and [`examples/lib/greetings.sh`](examples/lib/greetings.sh).

### (42). Brackets vs curly braces

`( )` runs the commands in a **subshell** (a copy): variable changes are lost. `{ ...; }` runs them in the **current shell**: changes stay.

```bash
# lib/greetings.sh
greetByName() {
	name=$1 # no `local`, so this writes the global name
	echo "Hi $name"
}

byeByName() {
	name=$1
	echo "Bye $name"
}
```

```bash
#!/usr/bin/env bash

. ./lib/greetings.sh || exit 1

name='bracket wont change variable definition'
echo "Before name = $name"
(greetByName damon) # will NOT overwrite the variable
echo "After name = $name" # bracket wont change variable definition

name='curly will change variable definition'
echo "Before name = $name"
{ greetByName damon; } # will overwrite the variable (needs the spaces and the ;)
echo "After name = $name" # damon
```

See [`examples/curly-vs-bracket.sh`](examples/curly-vs-bracket.sh).

### (43). return codes and stdout / stderr

`return` (and `exit`) only gives a status from 0 to 255: it wraps around (`256 % 256 = 0`). 0 = success, anything else = failure. Use `echo` to "return" real data.

```bash
return-limit() {
	echo "Returns only cover from 0 to 255"
	return 256 # becomes 0
}

var=$(return-limit)
code=$?
echo "the Result is $var and exit status is $code" # ... exit status is 0

# stdout (1) vs stderr (2):
return-limit() {
	echo "This goes to stdout" >&1 # send to channel 1 (the default anyway)
	echo "This goes to stderr" >&2 # send to channel 2

	return 0
}

var=$(return-limit 2>/dev/null) # $() only captures stdout; 2>/dev/null throws stderr away (not shown on screen)
code=$?

echo "output=$var, code=$code"
# output=This goes to stdout, code=0
# (without 2>/dev/null, "This goes to stderr" would be printed straight to the screen instead)
```

### (44). Parameter expansion

Needs bash 4+ (macOS `/bin/bash` 3.2 says `bad substitution`). No `$` before the name inside `${ }`.

```bash
nm="Ha he"
echo "${nm^^}"     # HA HE -> UPPERCASE
echo "${nm^^e}"    # Ha hE -> only capitalise letter e
echo "${nm,,}"     # ha he -> lowercase
echo "${nm,,[Hh]}" # ha he -> lowercase only H/h ([ha] would match only lowercase h and a, so nothing changes)
echo "${nm:3}"     # he    -> sub-string from index 3
echo "${nm:0:2}"   # Ha    -> sub-string, start at 0, take 2 characters

# defaults and required arguments (these work in bash 3.2 too)
name=${1:-Damon}                                # use Damon if $1 is empty or not given
name2=${2?'You must enter the second parameter!'} # no $2 -> print the message and exit with status 1
```

See [`examples/params-express.sh`](examples/params-express.sh).

### (45). Glob

Why we need glob: to avoid manually typing a large number of filenames, so it is faster and more accurate.

```bash
mkdir files
touch files/{foo,bar,baz}.{jpg,txt} # brace expansion, see (46)

printf '%s\n' files/* # * matches anything, results are sorted
# files/bar.jpg
# files/bar.txt
# files/baz.jpg
# files/baz.txt
# files/foo.jpg
# files/foo.txt

ls -1 files/*       # same output as the command above
ls -1 files/ba?.txt # ? matches exactly ONE character: files/bar.txt files/baz.txt (not bar1.txt)
```

If nothing matches, bash keeps the pattern as plain text (`files/nomatch*`).

### (46). Brace expansion

`{}` generates strings. Unlike glob, the files don't need to exist.

```bash
#!/usr/bin/env bash

filename='my-file'

echo "$filename."{txt,jpg,mov} # my-file.txt my-file.jpg my-file.mov

arr=("$filename."{txt,jpg,mov})

for item in "${arr[@]}"; do
	touch "$item" # create each file (no backquotes: they would try to run touch's output as a command)
done

echo {1..10} # 1 2 3 4 5 6 7 8 9 10
seq 10       # same numbers, one per line
```

See [`examples/brace-expansion.sh`](examples/brace-expansion.sh).

### (47). printf

```bash
#!/usr/bin/env bash

PS4='+ \D{%Y-%m-%d %H:%M:%S} ' # show the date and time before each set -x line
set -x

# for printing formatted data
word='Hello World'

printf "$word" # PLEASE NEVER DO THIS: any % or \ inside $word is treated as a format
# do this instead:
echo "$word"
# Or this:
printf '%s\n' "$word" # this is better as well

# leave some spaces: - aligns left, * takes the width (20) from the arguments
printf '<%-*s>\n' 20 aloha # <aloha               >

# reports an error when the data does not match the format
printf '%05d\n' hi # printf: hi: invalid number (and prints 00000)

# bash can write binary !!!
printf '%b' '\xff' | xxd # 00000000: ff

# printf can also assign the result to a variable
printf -v var 'aloha %s' damon
echo "$var" # aloha damon

# print the current time (bash 4.2+)
printf 'The datetime is %(%Y/%m/%d %H:%M:%S)T\n'

# -2 = the time this shell started (-1 = now)
printf 'The datetime is %(%Y/%m/%d %H:%M:%S)T name=%s\n' -2 damon
```

See [`examples/printf.sh`](examples/printf.sh).

### (48). Regex with BASH_REMATCH

`[[ string =~ regex ]]` is built into bash, so inside a loop it is much faster than starting `grep` / `sed` for every item (use [`time`](#40-time) to compare).

```bash
#!/usr/bin/env bash

set -x

regex='^.*\/(.*) - ([0-9]{4}-[0-9]{2}-[0-9]{2})\..*$'
# for file names like: party - 2026-12-13.jpg and no party - 2026-12-12.jpg

for file in ./images/*; do
	if ! [[ $file =~ $regex ]]; then # don't quote $regex, quotes make it a plain string
		echo "$file did not match pattern"
		continue
	fi

	name=${BASH_REMATCH[1]} # first ( ) group
	date=${BASH_REMATCH[2]} # second ( ) group
	echo "$date: $name"
done
# 2026-12-12: no party
# 2026-12-13: party
```

See [`examples/regex.sh`](examples/regex.sh).

### (49). mapfile / readarray

Two names for the same builtin (bash 4+): read a whole file into an array, one line per element.

```bash
#!/usr/bin/env bash

my_func() {
	local index=$1 line=$2 # mapfile passes the array index first, then the line
	echo "(mapfile) called with line $index: $line"
}

mapfile -t -C my_func -c 1 contents < my-file.txt # one command reads the whole file
# -t: remove trailing newlines (t for trim)
# -c 1: trigger the callback every 1 line
# -C my_func: the function to trigger (C for Callback)
# contents: the array to save the data into
# < my-file.txt: the file to read from

# print array
printf '<%s>\n' "${contents[@]}"
```

See [`examples/mapfile.sh`](examples/mapfile.sh).

### (50). Single vs double square brackets

In the simplest words: `[` is the basic old version, `[[` is the smarter upgrade. `[[` is safer: an unquoted variable that is empty or contains spaces doesn't break it, and it supports patterns (`==`), regex (`=~`), `&&` and `||`. `[[` is bash / zsh / ksh only, a plain `sh` script needs `[`.

I always use `[[` for my bash scripts ~

### (51). Compare numbers with -gt

Inside `[[ ]]`, `>` compares **text**, not numbers: `10 > 9` is false because `1` sorts before `9`.

```bash
a=10
b=9

# if [[ $a > $b ]]; then # this is wrong
if [[ $a -gt $b ]]; then
# Or do this:
# if (( a > b )); then
	echo "$a is greater than $b"
else
	echo "Oops, error"
fi
```

Inside `[ ]` it is even worse: `[ $a > $b ]` is a redirect, it creates a file called `9`.

### (52). ANSI colours

ANSI escape sequences change the style of terminal text. [This gist](https://gist.github.com/fnky/458719343aabd01cfb17a3a4f7296797) has the full list, here are some simple examples:

```bash
#!/usr/bin/env bash

printf '\e[1mBold\e[0m\n' # bold text (\e[0m resets the style)

printf '\e[1mBold\e[0m\n' | xxd # show the raw bytes: \e is 1b

printf '\e[33mYellow\e[0m\n' # yellow text ~

# To make our life much easier, use the tput command:
tput bold; echo Aloha; tput sgr0 # sgr0 = reset, otherwise everything after stays bold

# Time to cook: print all 256 colours
for i in {0..255}; do
	printf '\e[38;5;%dmColor %d\e[0m\n' "$i" "$i"
done
```

See [`examples/ascii-colors.sh`](examples/ascii-colors.sh).

### (53). Customised .bashrc

```bash
# set environment variables with export
export ENVIRONMENT_VARIABLE='A_VALUE' # eg: export TZ='Australia/Sydney'
alias lsal='ls -al' # set up a shortcut for a command
ls -p # adds / after folder names, easy to distinguish between file and folder

# a colordiff function, which is really cool (defined inside the .bashrc file):
colordiff() {
	local red=$(tput setaf 1 2>/dev/null)
	local green=$(tput setaf 2 2>/dev/null)
	local cyan=$(tput setaf 6 2>/dev/null)
	local reset=$(tput sgr0 2>/dev/null)

	diff -u "$@" | awk "
	/^-/ {
		# lines that start with a minus sign - (removed lines)
		printf(\"%s\", \"$red\");
	}
	/^\+/ {
		# lines that start with a plus sign + (added lines)
		printf(\"%s\", \"$green\");
	}
	/^@/ {
		# lines that start with @ (hunk headers like @@ -1,5 +1,7 @@)
		printf(\"%s\", \"$cyan\");
	}

	{
		# print \$0: print the entire line (the \$ is escaped because we're inside double quotes)
		print \$0 \"$reset\";
	}"

	return "${PIPESTATUS[0]}" # exit status of diff, not awk (0 = same, 1 = different)
}

colordiff users.csv users-1.csv
```

Try it with [`users.csv`](examples/users.csv) and [`users-1.csv`](examples/users-1.csv). `PIPESTATUS` must be uppercase in bash (zsh uses lowercase `pipestatus`, and starts counting from 1).

### (54). Readline shortcuts

| Key | What it does |
|-----|--------------|
| `ctrl + u` | delete from the cursor back to the beginning of the line (in zsh: the whole line) |
| `alt + t` | swap the two words around the cursor |

And so on: [readline cheatsheet](https://github.com/rstacruz/cheatsheets/blob/master/readline.md).

### (55). Bash pitfalls

A good reference to learn the common mistakes: [BashPitfalls](https://mywiki.wooledge.org/BashPitfalls).

### (56). Alias with arguments: use a function

```bash
greet() { echo "Hi $1, whats up ~"; } # on one line, the ; before } is required
greet damon # Hi damon, whats up ~

# instead of:
alias greet2='echo "Hi $1, whats up ~"'
greet2 damon # Hi , whats up ~ damon
```

An alias is only text replacement: it has no arguments of its own, so `damon` is always added at the end. With a function, the argument is put in the correct position.

---

## examples/

| File | What it shows |
|------|---------------|
| [`hello.sh`](examples/hello.sh) | `read -p` input |
| [`greet.sh`](examples/greet.sh) | `if` with `-n`: argument or prompt |
| [`script.sh`](examples/script.sh) | Variables + command substitution |
| [`loop.sh`](examples/loop.sh) | for loop, C-style `for ((...))`, `{a..f}`, `bash -n`, `$?` |
| [`conditional.sh`](examples/conditional.sh) | `[[ ]]` tests, `while` / `until` (waits until `greet_output2.txt` exists) |
| [`greeter.sh`](examples/greeter.sh) / [`greet_output.txt`](examples/greet_output.txt) | Functions, `local`, `"$@"`, `return` + `$?` |
| [`read-input.sh`](examples/read-input.sh) | `while read -r line` |
| [`case.sh`](examples/case.sh) | `case` switch |
| [`index-array.sh`](examples/index-array.sh) | Indexed + associative arrays |
| [`file.txt`](examples/file.txt) | Sample input file |
| [`lesson-3.txt`](examples/lesson-3.txt) | vim cheatsheet (and the `mv` overwrite lesson) |
| [`builtin.txt`](examples/builtin.txt) | Output of `compgen -b` |
| [`arithmetic-expression.sh`](examples/arithmetic-expression.sh) | `$(( ))`, `**`, `++`, shifts, ternary, octal `012` |
| [`process-substitution.sh`](examples/process-substitution.sh) | `while read ... done < <(cmd)` |
| [`char-by-char.sh`](examples/char-by-char.sh) | `${#str}` and `${str:i:1}` |
| [`params-express.sh`](examples/params-express.sh) | `${1:-default}`, `${2?error}` |
| [`sed-awk.sh`](examples/sed-awk.sh) / [`users.txt`](examples/users.txt) / [`users.csv`](examples/users.csv) | `sed` substitute, `awk` columns, `-F` |
| [`set.sh`](examples/set.sh) | `set -x` tracing |
| [`lib-import.sh`](examples/lib-import.sh) / [`lib/greetings.sh`](examples/lib/greetings.sh) | `source` / `.`, `. -p` (bash 5.3+) |
| [`curly-vs-bracket.sh`](examples/curly-vs-bracket.sh) | `( )` subshell vs `{ ;}` current shell |
| [`brace-expansion.sh`](examples/brace-expansion.sh) | `{txt,jpg,mov}`, `{1..10}`, `seq` |
| [`printf.sh`](examples/printf.sh) | `printf` formats, `-v`, dates, `PS4` with a timestamp |
| [`regex.sh`](examples/regex.sh) / [`images/`](examples/images/) | `[[ =~ ]]` and `BASH_REMATCH` |
| [`mapfile.sh`](examples/mapfile.sh) / [`my-file.txt`](examples/my-file.txt) | Read a file into an array, with a callback |
| [`ascii-colors.sh`](examples/ascii-colors.sh) | Bold, colours, `tput`, the 256 colour palette |
| [`users-1.csv`](examples/users-1.csv) | Changed copy of `users.csv`, to try `colordiff` |
| [`files/bar.txt`](examples/files/bar.txt) | Sample directory listing saved to a file |
