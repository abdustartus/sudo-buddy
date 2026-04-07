#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "Installing sudoers config..."
cp "$ROOT_DIR/sudoers/apt-nopasswd.template" "$ROOT_DIR/sudoers/apt-nopasswd"
sed -i "s/YOUR_USERNAME/$USER/g" "$ROOT_DIR/sudoers/apt-nopasswd"
sudo cp "$ROOT_DIR/sudoers/apt-nopasswd" /etc/sudoers.d/
sudo chmod 440 /etc/sudoers.d/apt-nopasswd
rm "$ROOT_DIR/sudoers/apt-nopasswd"

echo "Making scripts executable..."

chmod +x "$ROOT_DIR"/scripts/*.sh

echo "Installing to ~/.local/bin..."

mkdir -p ~/.local/bin
cp "$ROOT_DIR"/scripts/* ~/.local/bin/

echo "Done."
