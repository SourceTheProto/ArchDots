#!/bin/bash
if [ x"$@" = x"" ]; then
	echo "The wrong config mode is selected!"
	echo "Please check your command to make"
	echo "sure that power.rasi is the active config"
else
	exit 0
fi
