#!/usr/bin/env bash

set -x

regex='^.*\/(.*) - ([0-9]{4}-[0-9]{2}-[0-9]{2})\..*$'

for file in ./images/*; do
	if ! [[ $file =~ $regex ]]; then
		echo "$file did not match pattern"
		continue
	fi

	name=${BASH_REMATCH[1]}
	date=${BASH_REMATCH[2]}
	echo "$date: $name"
done

