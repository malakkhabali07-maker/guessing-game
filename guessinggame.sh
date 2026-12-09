#!/usr/bin/env bash

function count_files {
    ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ "$guess" -ne "$target" ]]
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative number."
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Your guess is too low. Try again."
    elif [[ "$guess" -gt "$target" ]]; then
        echo "Your guess is too high. Try again."
    fi
done

echo "Congratulations! You guessed the correct number of files ($target)."
