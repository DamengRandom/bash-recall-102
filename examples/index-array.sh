#!/usr/bin/env bash

first_array=(foo bar baz 'a string is one element because it is quoted')
echo "${first_array[0]}"
echo "${first_array[1]}"
echo "${first_array[2]}"

idx=${1:-0}
echo "idx: ${first_array[$idx]}"

second_array=("${first_array[@]}" "new element for second array")
second_array+=(buddy damon)

for item in "${second_array[@]}"; do
    echo "item is: $item"
done

echo "Second array length: ${#second_array[@]}"   # 7

declare -A arr
arr[key1]=1
arr[k2]=2

echo "${arr[key1]}"
echo "${arr[k2]}"
echo "Loop through the keys: ${!arr[*]}"
echo "Loop through the values: ${arr[*]}"

for key in "${!arr[@]}"; do
	value=${arr[$key]} # always remember to put $key otherwise, key cannot be read ..
	echo "Read $key=$value"
done

