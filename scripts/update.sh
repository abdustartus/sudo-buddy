#!/usr/bin/env bash
set -euo pipefail

LOG="$HOME/.local/logs/update.log"
mkdir -p "$(dirname "$LOG")"

echo "==== SYSTEM UPDATE START ====" | tee -a "$LOG"

sudo apt update 2>&1 | tee -a "$LOG"
sudo apt upgrade -y 2>&1 | tee -a "$LOG"
sudo apt autoremove -y 2>&1 | tee -a "$LOG"

echo "==== SYSTEM UPDATE COMPLETE ====" | tee -a "$LOG"
