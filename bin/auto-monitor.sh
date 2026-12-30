#!/bin/bash

PROJECT="/home/ubuntu/config-guard"
LOG="$PROJECT/logs/monitor.log"

echo "===== $(date) =====" >> "$LOG"

if "$PROJECT/bin/check.sh" >> "$LOG" 2>&1; then
    echo "[OK] System healthy" >> "$LOG"
else
    echo "[WARNING] Health check failed" >> "$LOG"

    if ! sudo nginx -t >> "$LOG" 2>&1; then
        echo "[ACTION] Attempting Nginx configuration repair" >> "$LOG"

        "$PROJECT/bin/repair.sh" >> "$LOG" 2>&1

        echo "[INFO] Checking system after repair" >> "$LOG"
        "$PROJECT/bin/check.sh" >> "$LOG" 2>&1
    else
        echo "[INFO] Nginx configuration valid; no automatic repair attempted" >> "$LOG"
    fi
fi
