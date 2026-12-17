#!/bin/bash

# basic read
# read -r foo
# echo "$foo"

# while loop read
while read -r line; do
	echo "Line of contents: $line"
done

