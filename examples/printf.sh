#!/usr/bin/env bash

PS4='+ \D{%Y-%m-%d %H:%M:%S} ' # prefix of each set -x line: date and time
set -x 

# for printing the formatted data
word='Hello World'

printf "$word" # PLEASE NEVER DO THIS: any % or \ inside $word is treated as a format
# do this instead: 
echo "$word"
# Or this:
printf '%s\n' "$word" # this is better as well

# leave some spaces: - aligns left, * takes the width (20) from the arguments
printf '<%-*s>\n' 20 aloha

# reports an error when the data does not match the format (invalid number, prints 00000)
printf '%05d\n' hi

# bash can write binary !!!
printf '%b' '\xff' | xxd

# printf can also assign the result to a variable
printf -v var 'aloha %s' damon
echo "$var"

# print the current time in a custom format (bash 4.2+)
printf 'The datetime is %(%Y/%m/%d %H:%M:%S)T\n'

# -2 = the time this shell started (-1 = now)
printf 'The datetime is %(%Y/%m/%d %H:%M:%S)T name=%s\n' -2 damon 

