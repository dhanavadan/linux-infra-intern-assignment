#!/bin/bash

echo "=== Running Validation Checks ==="

if systemctl is-active --quiet infra-demo.service; then
    echo "[PASS] infra-demo.service is running."
else
    echo "[FAIL] infra-demo.service is not running."
fi

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080)
if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "[PASS] HTTP endpoint on port 8080 responded with 200 OK."
else
    echo "[FAIL] HTTP endpoint failed. Status: $HTTP_STATUS"
fi

if sudo ufw status | grep -q "8080/tcp.*ALLOW"; then
    echo "[PASS] Port 8080 is allowed in UFW."
else
    echo "[FAIL] Port 8080 is missing from UFW."
fi

if id "infra_ops" &>/dev/null; then
    echo "[PASS] infra_ops user exists."
fi

echo -e "\n=== Recent Service Logs ==="
journalctl -u infra-demo.service -n 5 --no-pager
