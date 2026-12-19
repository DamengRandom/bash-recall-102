#!/usr/bin/env bash

filename='my-file'

echo "$filename."{txt,jpg,mov}

arr=("$filename."{txt,jpg,mov})

for item in "${arr[@]}"; do
	 # touch "$item" # can be used to create the files
	 echo "$item"
done

# {} brace expansion can be used for numeric:

echo {1..10} # 1 2 3 4 5 6 7 8 9 10
# Or use the seq command (one number per line)
seq 10

