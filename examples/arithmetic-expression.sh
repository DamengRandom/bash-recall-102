#!/usr/bin/env bash

thing=$(( 1+1 )) # double brackets means arithmetic expression

echo "$thing result in arithmetic way"

a=2
b=3

echo "Result in variable format: $(( $a ** $b ))" # 2 power of 3

c=4
echo "C++ $(( c++ ))" # still 4

d=5

echo "Result shift to left:  $(( d<<=5 ))" # it means 5 multiply by 2 power of 5 5 * 2 ^ 5 = 5 * 32 = 160 

e=6
echo "Multiply:  $(( e *= 7 ))"


f=8

echo "Result shift to the right side example: $(( f>>=9 ))"

# We are shifting 8 to the right by 9 positions.
# Math behind:
# 8 ÷ 2^9
# 8 ÷ 512 = 0.015625. Because Bash uses integers, it drops the decimal.
# Result: 0

g=10
h=11

(( max = g > h ? g : h ))

echo "Ternary operator in bash, max=$max"

i=012

echo "$i"
echo "$(( i ))" # 10: leading 0 means octal (1*8 + 2)

j=13
k=0

while ((k < j)); do
	echo "K is: $k"
	((k++)) # will be math plus 1 
done

