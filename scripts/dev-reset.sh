#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Updating system..."
"$SCRIPT_DIR/update.sh"

echo "Restarting docker..."
sudo systemctl restart docker

echo "Cleaning logs..."
"$SCRIPT_DIR/cleanup.sh"

echo "Development environment reset complete."
