#!/usr/bin/env bash

greet() {
	echo "Hi $1 ~"
}

bye() {
	echo "Bye $1 ~"
}

greetByName() {
	name=$1
	echo "Hi $name"
}

byeByName() {
	name=$1
	echo "Bye $name"
}

