#!/bin/bash
# Counts failed SSH login attempts from auth.log

LOG_FILE="/var/log/auth.log"
echo "Top IPs with failed SSH login attempts:"
grep "Failed password" "$LOG_FILE" | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr | head -n 5