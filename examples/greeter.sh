#!/bin/bash

greet() {
	local name=$1
	echo "Hello get called from greet function: $name"
	return 0 # prove that nothing failed as returned as 0
}

for name in "$@"; do
	# greet "$name" >> greet_output.txt
	greet "$name"
	./greet.sh "$name" # greet.sh reads $1 (hello.sh ignores arguments and always prompts)
done

var=`greet damon`

echo "We can call another bash script to run, var is $var"

greet vim

echo "Any function failure: $?"
