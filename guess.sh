#!/usr/bin/env bash
set -euo pipefail

MAX_GUESSES=10
RANGE_MIN=1
RANGE_MAX=100

play_game() {
  local secret=$(( RANDOM % (RANGE_MAX - RANGE_MIN + 1) + RANGE_MIN ))
  local guesses_left=$MAX_GUESSES
  local guess

  echo ""
  echo "I'm thinking of a number between $RANGE_MIN and $RANGE_MAX."
  echo "You have $MAX_GUESSES guesses. Good luck!"
  echo ""

  while (( guesses_left > 0 )); do
    echo -n "Guesses remaining: $guesses_left  > "
    read -r guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
      echo "Please enter a valid number."
      continue
    fi

    (( guesses_left-- ))

    if (( guess < secret )); then
      echo "Too low!"
    elif (( guess > secret )); then
      echo "Too high!"
    else
      echo ""
      echo "Correct! The number was $secret."
      echo "You got it in $(( MAX_GUESSES - guesses_left )) guess(es)."
      return 0
    fi
  done

  echo ""
  echo "Out of guesses! The number was $secret. Better luck next time."
  return 1
}

main() {
  echo "Welcome to the Number Guessing Game!"
  play_game || true
}

main
