#!/usr/bin/env bash

printf '\e[1mBold\e[0m\n' # make text Bold in a bold format

printf '\e[1mBold\e[0m\n' | xxd # show the raw bytes: \e is 1b

printf '\e[33mYellow\e[0m\n' # give text a yellow color ~

# In order to make our life much easier, use the tput command:

tput bold; echo Aloha; tput sgr0 # sgr0 resets the style, otherwise everything after stays bold

# Time to cook

for i in {0..255}; do
	printf '\e[38;5;%dmColor %d\e[0m\n' "$i" "$i"
done

