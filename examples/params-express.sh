#!/usr/bin/env bash

name=${1:-Damon} #:- Damon means give a default value to this argument if nothing passed in

echo "Hi $name"

echo 'done'

name2=${2?'You must enter the second parameter!'}

echo "Hello $name2"

echo 'complete'


