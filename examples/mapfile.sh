#!/usr/bin/env bash

my_func() {
	local index=$1 line=$2 # mapfile passes the array index first, then the line
	echo "(mapfile) called with line $index: $line"
}

mapfile -t -C my_func -c 1 contents < my-file.txt

# print array
printf '<%s>\n' "${contents[@]}"

