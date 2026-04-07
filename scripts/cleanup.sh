#!/usr/bin/env bash
set -euo pipefail

LOG="$HOME/.local/logs/cleanup.log"
mkdir -p "$(dirname "$LOG")"

echo "==== CLEANUP START ====" | tee -a "$LOG"

sudo apt clean 2>&1 | tee -a "$LOG"
sudo journalctl --vacuum-time=7d 2>&1 | tee -a "$LOG"
sudo journalctl --vacuum-size=100M 2>&1 | tee -a "$LOG"

echo "==== CLEANUP COMPLETE ====" | tee -a "$LOG"
