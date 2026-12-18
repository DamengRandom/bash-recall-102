#!/usr/bin/env bash

set -x

first_name='damon'
last_name='wu'

full_name="$first_name $last_name"

if [[ $first_name == 'damon' ]]; then
	echo 'Hey damon, whats up ~'
fi

echo "Hello $full_name!"


