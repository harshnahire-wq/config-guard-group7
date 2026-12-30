#!/bin/bash

set -e

CONFIG="/etc/nginx/sites-available/default"
GOOD="/etc/nginx/sites-available/default.configguard-good"
BACKUP="$HOME/config-guard/backups/default-$(date +%Y%m%d-%H%M%S)"

echo "===== CONFIG GUARD REPAIR ====="

echo "[1] Checking configuration..."

if sudo nginx -t; then
    echo "[PASS] Configuration already valid"
    exit 0
fi

echo "[2] Backing up current configuration..."
sudo cp "$CONFIG" "$BACKUP"

echo "[3] Restoring known-good configuration..."
sudo cp "$GOOD" "$CONFIG"

echo "[4] Validating repaired configuration..."

if sudo nginx -t; then
    sudo systemctl reload nginx
    echo "[SUCCESS] Configuration repaired"
else
    echo "[FAIL] Repair unsuccessful"
    echo "[5] Rolling back..."
    sudo cp "$BACKUP" "$CONFIG"
    sudo nginx -t || true
    echo "[ROLLBACK] Previous configuration restored"
    exit 1
fi
