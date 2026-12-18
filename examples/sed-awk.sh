#!/usr/bin/env bash

echo "Thanks to damon, who is a great person" | sed 's/damon/Mr X/'

awk '{print $1}' users.txt

awk '{print $1 " - " $3}' users.txt # make a custom format for texts

awk '$2 > 27 {print $1, $2}' users.txt # find users who are older than 27

awk '{print NR, $1}' users.txt # NR means number of records, so we are printing number next to the name

awk -F ',' '{print $3}' users.csv # using -F with , for the result display

awk -F ' ' '{print $2}' users.txt # using space as character

