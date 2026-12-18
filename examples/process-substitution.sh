#!/usr/bin/env bash

words_count=$(grep -c d /usr/share/dict/words)

echo "Total words from current file $words_count"


i=0

while read -r word; do
	echo "$word"
	((i++))
done < <(grep d /usr/share/dict/words) # <(...) this is the process substitution

echo "Found $i words"


echo <(uname) # we can do simple process substitution
cat <(uname)

