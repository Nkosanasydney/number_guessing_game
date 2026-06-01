#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# enforce 22 character limit
while [[ ${#USERNAME} -gt 22 ]]
do
  echo "Username must be 22 characters or less"
  read USERNAME
done

USER_INFO=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$USERNAME'")

# NEW USER
if [[ -z $USER_INFO ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')" > /dev/null
else
  GAMES_PLAYED=$(echo $USER_INFO | cut -d'|' -f1)
  BEST_GAME=$(echo $USER_INFO | cut -d'|' -f2)

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# GAME START
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESSES=0

echo "Guess the secret number between 1 and 1000:"
read GUESS

while [[ $GUESS -ne $SECRET_NUMBER ]]
do
  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    ((GUESSES++))

    if [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
    else
      echo "It's higher than that, guess again:"
    fi
  fi

  read GUESS
done

((GUESSES++))

echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

# UPDATE USER STATS
USER_INFO=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$USERNAME'")

GAMES_PLAYED=$(echo $USER_INFO | cut -d'|' -f1)
BEST_GAME=$(echo $USER_INFO | cut -d'|' -f2)

# handle NULL best_game
if [[ -z $BEST_GAME ]]
then
  BEST_GAME=$GUESSES
elif [[ $GUESSES -lt $BEST_GAME ]]
then
  BEST_GAME=$GUESSES
fi

((GAMES_PLAYED++))

$PSQL "UPDATE users SET games_played=$GAMES_PLAYED, best_game=$BEST_GAME WHERE username='$USERNAME'" > /dev/null