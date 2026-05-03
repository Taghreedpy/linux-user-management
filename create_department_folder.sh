#!/bin/bash

DEPARTMENTS=("it" "hr" "finance" "sales" "management")
BASE_DIR="/company"

sudo mkdir -p "$BASE_DIR"

for group in "${DEPARTMENTS[@]}"; do
  sudo groupadd -f "$group"
  sudo mkdir -p "$BASE_DIR/$group"
  sudo chown root:"$group" "$BASE_DIR/$group"
  sudo chmod 770 "$BASE_DIR/$group"

  echo "Created folder: $BASE_DIR/$group"
  echo "Owner: root:$group"
  echo "Permissions: 770"
  echo "------------------------"
done
