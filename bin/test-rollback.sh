#!/bin/bash

set -e

echo "===== CONFIG GUARD ROLLBACK TEST ====="

TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT

CONFIG="$TEST_DIR/nginx.conf"
BACKUP="$TEST_DIR/nginx.conf.backup"

echo "original configuration" > "$CONFIG"

echo "[1] Creating backup..."
cp "$CONFIG" "$BACKUP"

echo "[2] Simulating failed repair..."
echo "invalid configuration" > "$CONFIG"

echo "[3] Rolling back..."
cp "$BACKUP" "$CONFIG"

echo "[4] Verifying rollback..."

if cmp -s "$CONFIG" "$BACKUP"; then
    echo "[PASS] Rollback successful"
else
    echo "[FAIL] Rollback failed"
    exit 1
fi

echo "===== TEST COMPLETED ====="
