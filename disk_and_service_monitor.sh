#!/bin/bash
# Monitors Nginx service and checks root disk usage

SERVICE="nginx"
THRESHOLD=80

if ! systemctl is-active --quiet "$SERVICE"; then
    echo "$(date): $SERVICE is down. Restarting..."
    systemctl restart "$SERVICE"
else
    echo "$(date): $SERVICE is running fine."
fi

USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//g')
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "$(date): WARNING - Disk usage is at ${USAGE}%!"
fi