#!/bin/bash

for thing in foo bar baz bat; do
	echo "thing is $thing"
done

bash -n ./loop.sh

echo "Error occurred counter: $?"

