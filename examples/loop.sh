#!/bin/bash

for thing in foo bar baz bat; do
	echo "thing is $thing"
done


number=$1

if [[ -n $number ]]; then
	for((i=0; i<number; i++)); do
		echo "Number looping with: $i"
	done
else 
	echo 'You need to enter a number value first before render a number based for loop'
fi


for char in {a..f}; do
	echo "Character loop: $char"
done


bash -n ./loop.sh

echo "Error occurred counter: $?"

