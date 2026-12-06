#!/bin/bash
# Greets the user and shows basic info (variables, input, conditionals)
read -p "Enter your name: " name
hour=$(date +%H)
if   [ "$hour" -lt 12 ]; then greet="Good morning"
elif [ "$hour" -lt 17 ]; then greet="Good afternoon"
else greet="Good evening"; fi
echo "$greet, $name! Today is $(date '+%A, %d %B %Y')."
