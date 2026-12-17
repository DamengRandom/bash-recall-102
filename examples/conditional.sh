#!/bin/bash

a=1
b=1

if [[ $a == $b ]]; then
	echo 'a and b are same value'
fi

c=2
d=3

if [[ $c != $d ]]; then
	echo 'c and d are NOT same value'
fi

if [[ -f greet_output.txt ]]; then
	echo 'greet_output.txt file exists and is a file'
fi

while [[ -f greet_output1.txt ]]; do
	echo 'greet_output.txt file exists'
	sleep 1
done

echo 'File does not exist anymore ..'

until [[ -f greet_output2.txt ]]; do
	echo 'greet_output.txt file exists'
	sleep 1
done

echo 'File does exist now ..'

