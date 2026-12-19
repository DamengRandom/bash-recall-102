#!/usr/bin/env bash

set -x

libdirs=./lib # folders to search, colon separated like PATH (bash 5.3+ only)
. -p "$libdirs" greetings.sh || exit 1

# source ./lib/greetings.sh || exit 1 # do the import using source, if failed, exit the program

# or using dot, eg: . ./lib/greetings.sh

greet damon
greet hehe
bye buddy

