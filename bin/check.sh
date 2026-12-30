#!/bin/bash

echo "===== CONFIG GUARD HEALTH CHECK ====="

FAILED=0

echo "[1] Checking Nginx configuration..."
if sudo nginx -t 2>/dev/null; then
    echo "[PASS] Nginx configuration valid"
else
    echo "[FAIL] Nginx configuration invalid"
    FAILED=1
fi

echo "[2] Checking Nginx service..."
if systemctl is-active --quiet nginx; then
    echo "[PASS] Nginx service running"
else
    echo "[FAIL] Nginx service stopped"
    FAILED=1
fi

echo "[3] Checking website..."
if curl -fsS --max-time 5 http://localhost >/dev/null; then
    echo "[PASS] Website accessible"
else
    echo "[FAIL] Website unavailable"
    FAILED=1
fi

echo "[4] Checking Helper VM..."
if curl -fsS --max-time 5 \
    http://172.31.11.193:5000/health | grep -q '"status": "healthy"'; then
    echo "[PASS] Helper VM connected"
else
    echo "[FAIL] Helper VM unreachable or unhealthy"
    FAILED=1
fi

echo "===================================="

if [ "$FAILED" -eq 0 ]; then
    echo "SYSTEM HEALTHY"
else
    echo "SYSTEM UNHEALTHY"
fi

exit "$FAILED"
