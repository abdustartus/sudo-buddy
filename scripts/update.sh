#!/usr/bin/env bash
set -euo pipefail

LOG="$HOME/.local/logs/update.log"
mkdir -p "$(dirname "$LOG")"

NOW=$(date +"%Y-%m-%d %H:%M:%S")

echo "------------------------------------------" | tee -a "$LOG"
echo "Starting System Maintenance at: $NOW" | tee -a "$LOG"
echo "------------------------------------------" | tee -a "$LOG"

echo "Checking for available updates..." | tee -a "$LOG"
sudo /usr/bin/apt update 2>&1 | tee -a "$LOG"
echo "Package lists updated." | tee -a "$LOG"

echo "Upgrading installed packages..." | tee -a "$LOG"
sudo /usr/bin/apt upgrade -y 2>&1 | tee -a "$LOG"

UPGRADABLE=$(apt list --upgradable 2>/dev/null | grep -vc "Listing...")
if [ "$UPGRADABLE" -gt 0 ]; then
    echo "Note: $UPGRADABLE package(s) were deferred (Phased Updates)." | tee -a "$LOG"
else
    echo "All packages upgraded." | tee -a "$LOG"
fi

echo "Removing unnecessary dependencies..." | tee -a "$LOG"
sudo /usr/bin/apt autoremove -y 2>&1 | tee -a "$LOG"
echo "Unused packages removed." | tee -a "$LOG"

echo "------------------------------------------" | tee -a "$LOG"
echo "System is fully up to date." | tee -a "$LOG"
echo "------------------------------------------" | tee -a "$LOG"
