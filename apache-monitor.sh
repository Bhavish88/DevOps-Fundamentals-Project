#!/bin/bash

SERVICE="apache2"

if systemctl is-active --quiet "$SERVICE"; then
    echo "[OK] $SERVICE service is running normally."
else
    echo "[ALERT] $SERVICE service is stopped! Attempting restart..."
    sudo systemctl start "$SERVICE"
    if systemctl is-active --quiet "$SERVICE"; then
        echo "[SUCCESS] $SERVICE service has been restarted and is now active."
    else
        echo "[ERROR] Failed to restart $SERVICE service. Check systemctl status."
        exit 1
    fi
fi
