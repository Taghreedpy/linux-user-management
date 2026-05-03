#!/bin/bash

if [ "$#" -ne 2 ]; then
  echo "Usage: sudo ./create_user.sh username group"
  echo "Example: sudo ./create_user.sh sara hr"
  exit 1
fi

USER_NAME="$1"
GROUP_NAME="$2"

read -s -p "Enter password for $USER_NAME: " PASSWORD
echo
read -s -p "Confirm password: " PASSWORD_CONFIRM
echo

if [ "$PASSWORD" != "$PASSWORD_CONFIRM" ]; then
  echo "Passwords do not match."
  exit 1
fi

if [ ${#PASSWORD} -lt 8 ]; then
  echo "Password must be at least 8 characters."
  exit 1
fi

if ! [[ "$PASSWORD" =~ [A-Z] ]]; then
  echo "Password must contain at least one uppercase letter."
  exit 1
fi

if ! [[ "$PASSWORD" =~ [a-z] ]]; then
  echo "Password must contain at least one lowercase letter."
  exit 1
fi

if ! [[ "$PASSWORD" =~ [0-9] ]]; then
  echo "Password must contain at least one number."
  exit 1
fi

if ! [[ "$PASSWORD" =~ [^a-zA-Z0-9] ]]; then
  echo "Password must contain at least one special character."
  exit 1
fi

sudo groupadd -f "$GROUP_NAME"

sudo useradd -m -s /bin/bash "$USER_NAME"

echo "$USER_NAME:$PASSWORD" | sudo chpasswd

sudo usermod -aG "$GROUP_NAME" "$USER_NAME"

echo "Created user: $USER_NAME"
echo "Added to group: $GROUP_NAME"
echo "Home folder created: /home/$USER_NAME"
