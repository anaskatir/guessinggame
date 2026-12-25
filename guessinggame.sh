#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
  local count=$(ls -1 | wc -l)
  echo $count
}

file_count=$(get_file_count)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $file_count ]]
do
  read -p "Enter your guess: " guess

  if [[ $guess -lt $file_count ]]
  then
    echo "Too low! Try again."
  elif [[ $guess -gt $file_count ]]
  then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed the right number of files: $file_count."
  fi
done
