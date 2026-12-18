#!/usr/bin/env bash

str='damon wu'

len=${#str}

for((i = 0; i < len; i++)); do
	c=${str:i:1} # will print str value char by char line by line
	echo "$c"
done

