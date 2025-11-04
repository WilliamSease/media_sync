#!/bin/bash

# simple script to keep a list of server directories local machine directories at parity.
USER="xxxxxxxxxxxxxxx" # user server expects
HOST="192.168.0.xx" # server local ip

# List of HDD directories and server directories
PAIRS=(
  "./folder1 /media/mountPoint/folder1" #left is local directory relative to script location, right is an absolute location on your server
  "./folder2 /media/mountPoint/folder2"
)

read -s -p "Enter rsync password: " SSHPASS
export SSHPASS
echo

echo "(u)pload (Drive -> Server)"
echo "(d)ownload (Server -> Drive)"
read -p "(u/d): " MODE

RSYNC_OPTS="-avz --fuzzy --delete-after --progress"

for pair in "${PAIRS[@]}"; do
  HDD_DIR=$(echo "$pair" | awk '{print $1}')
  SRV_DIR=$(echo "$pair" | awk '{print $2}')
  if [[ "$MODE" =~ ^[Dd]$ ]]; then
    sshpass -e rsync $RSYNC_OPTS "${USER}@${HOST}:${SRV_DIR}/" "$HDD_DIR/"
  else
    sshpass -e rsync $RSYNC_OPTS "$HDD_DIR/" "${USER}@${HOST}:${SRV_DIR}/"
  fi
done