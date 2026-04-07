#!/usr/bin/env bash
set -euo pipefail

SERVICE="$1"

case "$SERVICE" in
    docker|NetworkManager)
        ;;
    *)
        echo "Allowed services: docker, NetworkManager"
        exit 1
        ;;
esac

echo "Restarting $SERVICE..."

sudo systemctl restart "$SERVICE"

echo "Done."
