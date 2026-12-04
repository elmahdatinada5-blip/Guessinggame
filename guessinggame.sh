#!/bin/bash

count_files() {
	find . -maxdepth 1 -type f | wc -l
}

play_game() {
	local total
	local guess

	total=$(count_files)

	echo "Welcome to the Guessing Game!"
	echo "How many files are in the current directory?"

	while true; do
		read -r -p "Enter your guess: " guess
		
		if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
			echo "Please enter a valid non-negative integer."
		
		elif (( guess < total )); then
			echo "Your guess is too low. Try again!"

		elif (( guess > total )); then 
			echo "Your guess is too high. Try again!"

		else 
			echo "Congratulations! You guessed correctly!"
			break
		fi
	done
}

play_game
