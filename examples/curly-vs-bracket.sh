#!/usr/bin/env bash

. ./lib/greetings.sh || exit 1

name='bracket wont change variable definition'

echo "Before name = $name"

(greetByName damon)

echo "After name = $name"


name='curly will change variable definition'

echo "Before name = $name"

{ greetByName damon; }

echo "After name = $name"


