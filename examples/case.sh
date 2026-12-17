#!/bin/bash

s=$1

case "$s" in
	damon)
		echo hi damon
		;;
	mate | pal | z*)
		echo wow, cheers mate ~
		;;
	man)
		echo man man man
		;;
	*) echo Oops, bad input detected ..;;
esac

